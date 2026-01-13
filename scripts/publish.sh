#!/bin/bash

# Skill发布脚本
# 将skill打包并发布到 ~/.claude/skills 目录

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 配置
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_DIR="$HOME/.claude/skills"
BACKUP_DIR="$TARGET_DIR/.backups"
PACKAGE_SCRIPT="$HOME/.claude/plugins/cache/anthropic-agent-skills/example-skills/69c0b1a06741/skills/skill-creator/scripts/package_skill.py"

# 选项
FORCE=false
NO_BACKUP=false
DRY_RUN=false

# 打印帮助信息
print_help() {
    cat << EOF
用法: $0 [选项] [skill-name|--all]

发布skill到 ~/.claude/skills 目录

参数:
    <skill-name>        要发布的skill名称（可选，不指定时交互式选择）
    --all              发布所有skills

选项:
    -f, --force        强制覆盖，不提示
    --no-backup        不创建备份
    --dry-run          模拟运行，不实际复制文件
    -h, --help         显示此帮助信息

示例:
    $0                              # 交互式选择skill
    $0 requirement-clarify          # 发布指定skill
    $0 --all                        # 发布所有skills
    $0 --dry-run requirement-clarify # 模拟发布
EOF
}

# 打印消息
log_info() {
    echo -e "${BLUE}ℹ${NC} $1" >&2
}

log_success() {
    echo -e "${GREEN}✓${NC} $1" >&2
}

log_warning() {
    echo -e "${YELLOW}⚠${NC} $1" >&2
}

log_error() {
    echo -e "${RED}✗${NC} $1" >&2
}

# 检查skill目录是否存在
check_skill_exists() {
    local skill_name=$1
    if [ ! -d "$PROJECT_DIR/$skill_name" ]; then
        log_error "Skill目录不存在: $skill_name"
        return 1
    fi
    if [ ! -f "$PROJECT_DIR/$skill_name/SKILL.md" ]; then
        log_error "SKILL.md文件不存在: $skill_name/SKILL.md"
        return 1
    fi
    return 0
}

# 打包skill
package_skill() {
    local skill_name=$1
    local skill_dir="$PROJECT_DIR/$skill_name"

    log_info "打包skill: $skill_name"

    if [ ! -f "$PACKAGE_SCRIPT" ]; then
        log_error "打包脚本不存在: $PACKAGE_SCRIPT"
        return 1
    fi

    # 运行打包脚本
    if ! python3 "$PACKAGE_SCRIPT" "$skill_dir" "$PROJECT_DIR" > /dev/null 2>&1; then
        log_error "打包失败: $skill_name"
        return 1
    fi

    local skill_file="$PROJECT_DIR/${skill_name}.skill"
    if [ ! -f "$skill_file" ]; then
        log_error "打包文件未生成: ${skill_name}.skill"
        return 1
    fi

    log_success "打包完成: ${skill_name}.skill"
    echo "$skill_file"
}

# 备份已存在的skill
backup_skill() {
    local skill_name=$1
    local target_file="$TARGET_DIR/${skill_name}.skill"

    if [ ! -f "$target_file" ]; then
        return 0
    fi

    if [ "$NO_BACKUP" = true ]; then
        log_warning "跳过备份（--no-backup）"
        return 0
    fi

    mkdir -p "$BACKUP_DIR/$skill_name"
    local timestamp=$(date +%Y%m%d-%H%M%S)
    local backup_file="$BACKUP_DIR/$skill_name/${skill_name}-${timestamp}.skill"

    cp "$target_file" "$backup_file"
    log_success "已备份到: $backup_file"
}

# 发布skill
publish_skill() {
    local skill_name=$1

    echo ""
    log_info "=========================================="
    log_info "发布skill: $skill_name"
    log_info "=========================================="

    # 检查skill是否存在
    if ! check_skill_exists "$skill_name"; then
        return 1
    fi

    # 打包skill
    local skill_file=$(package_skill "$skill_name")
    if [ $? -ne 0 ]; then
        return 1
    fi

    # 检查目标目录
    mkdir -p "$TARGET_DIR"

    local target_file="$TARGET_DIR/${skill_name}.skill"
    local is_update=false

    if [ -f "$target_file" ]; then
        is_update=true
        log_warning "Skill已存在: ${skill_name}.skill"

        if [ "$FORCE" = false ] && [ "$DRY_RUN" = false ]; then
            read -p "是否更新? (y/N) " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                log_info "取消发布"
                rm -f "$skill_file"
                return 0
            fi
        fi

        # 备份
        backup_skill "$skill_name"
    fi

    # 复制文件
    if [ "$DRY_RUN" = true ]; then
        log_info "[DRY RUN] 将复制: $skill_file -> $target_file"
    else
        cp "$skill_file" "$target_file"
        if [ "$is_update" = true ]; then
            log_success "Skill已更新: $target_file"
        else
            log_success "Skill已发布: $target_file"
        fi
    fi

    # 清理临时文件
    rm -f "$skill_file"

    echo ""
}

# 获取所有skill
get_all_skills() {
    find "$PROJECT_DIR" -maxdepth 1 -type d -not -name ".*" -not -name "scripts" | while read dir; do
        local skill_name=$(basename "$dir")
        if [ "$skill_name" != "$(basename "$PROJECT_DIR")" ] && [ -f "$dir/SKILL.md" ]; then
            echo "$skill_name"
        fi
    done
}

# 交互式选择skill
select_skill_interactive() {
    local skills=$(get_all_skills)

    if [ -z "$skills" ]; then
        log_error "没有找到任何skill"
        exit 1
    fi

    # 转换为数组
    local skill_array=()
    while IFS= read -r skill; do
        skill_array+=("$skill")
    done <<< "$skills"

    # 显示列表
    echo "" >&2
    log_info "可用的Skills:"
    echo "" >&2
    local i=1
    for skill in "${skill_array[@]}"; do
        echo "  $i) $skill" >&2
        ((i++))
    done
    echo "" >&2

    # 获取用户输入
    local choice
    while true; do
        read -p "请选择要发布的skill (1-${#skill_array[@]}, 或按q退出): " choice >&2

        if [ "$choice" = "q" ] || [ "$choice" = "Q" ]; then
            log_info "已取消"
            echo ""  # 返回空字符串表示取消
            return 0
        fi

        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "${#skill_array[@]}" ]; then
            echo "${skill_array[$((choice-1))]}"
            return 0
        else
            log_error "无效的选择，请输入 1-${#skill_array[@]} 或 q"
        fi
    done
}

# 主函数
main() {
    local skill_name=""
    local publish_all=false

    # 解析参数
    while [[ $# -gt 0 ]]; do
        case $1 in
            -h|--help)
                print_help
                exit 0
                ;;
            -f|--force)
                FORCE=true
                shift
                ;;
            --no-backup)
                NO_BACKUP=true
                shift
                ;;
            --dry-run)
                DRY_RUN=true
                shift
                ;;
            --all)
                publish_all=true
                shift
                ;;
            -*)
                log_error "未知选项: $1"
                print_help
                exit 1
                ;;
            *)
                skill_name=$1
                shift
                ;;
        esac
    done

    # 检查参数
    if [ "$publish_all" = false ] && [ -z "$skill_name" ]; then
        # 交互式选择skill
        skill_name=$(select_skill_interactive)
        # 如果用户取消，退出
        if [ -z "$skill_name" ]; then
            exit 0
        fi
    fi

    # 发布
    if [ "$publish_all" = true ]; then
        log_info "发布所有skills..."
        local skills=$(get_all_skills)
        if [ -z "$skills" ]; then
            log_warning "没有找到任何skill"
            exit 0
        fi

        local success_count=0
        local fail_count=0

        while IFS= read -r skill; do
            if publish_skill "$skill"; then
                ((success_count++))
            else
                ((fail_count++))
            fi
        done <<< "$skills"

        echo ""
        log_info "=========================================="
        log_success "成功: $success_count"
        if [ $fail_count -gt 0 ]; then
            log_error "失败: $fail_count"
        fi
        log_info "=========================================="
    else
        publish_skill "$skill_name"
    fi

    if [ "$DRY_RUN" = false ]; then
        echo ""
        log_info "提示: 重启Claude Code或使用 /skills reload 来加载新的skills"
    fi
}

main "$@"
