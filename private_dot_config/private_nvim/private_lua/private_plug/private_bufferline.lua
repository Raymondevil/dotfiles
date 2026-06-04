local bufferline = require("bufferline")
bufferline.setup({
    options = {
       mode = "buffers",
        numbers = "ordinal", -- o "buffer_id" o un callback
        indicator = {
            icon = '▎', -- Icono para el buffer activo
            style = 'icons',
        },
        buffer_close_icon = '🚫',
        modified_icon = '✅',
        close_icon = '❎',
        --left_trunc_icon = '◀',
        left_trunc_icon = '',
        --right_trunc_icon = '▶',
        right_trunc_icon = '',
        themable = true,
        max_name_length = 18,
        max_prefix_length = 15,
        tab_size = 20,
        show_buffer_close_icons = true,
        show_close_icon = true,
        show_tab_indicators = true,
        show_duplicate_tokens = true,
        persist_buffer_sort = true,
        separator_style = "flat", -- 'slant', 'slant' 'padded_slant', 'flat', 'padded_flat'
        enforce_regular_tabs = true,
        always_show_bufferline = true,
        sort_by = 'insert_after_current',
        diagnostics = 'nvim_lsp', -- o 'coc'
        diagnostics_indicator = function(count, level, diagnostics_dict, context)
            local s = ' '
            for e, n in pairs(diagnostics_dict) do
                local icon = e == 'error' and '♦' or (e == 'warn' and '♠' or '♣')
                s = s .. n .. icon
            end
            return s
        end,
    },
    highlights = {
             fill = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            background = {
                fg = '#F34536',
                bg = '#021100',
            },
            tab = {
                fg = '#F34536',
                bg = '#021100',
            },
            tab_selected = {
                fg = '#F34536',
                bg = '#021100',
            },
            tab_separator = {
              fg = '#02FF5E',
              bg = '#021100',
            },
            tab_separator_selected = {
              fg = '#02FF5E',
              bg = '#021100',
              sp = '#FF5540',
              -- underline = '<colour-value-here>',
            },
            tab_close = {
                fg = '#CB93FF',
                bg = '#021100',
            },
            close_button = {
                fg = '#CB93FF',
                bg = '#021100',
            },
            close_button_visible = {
                fg = '#CB93FF',
                bg = '#021100',
            },
            close_button_selected = {
                fg = '#CB93FF',
                bg = '#021100',
            },
            buffer_visible = {
                fg = '#CB93FF',
                bg = '#021100',
            },
            buffer_selected = {
                fg = '#CB93FF',
                bg = '#021100',
                bold = true,
                italic = true,
            },
            numbers = {
                fg = '#F2AFFF',
                bg = '#021100',
            },
            numbers_visible = {
                fg = '#F2AFFF',
                bg = '#021100',
            },
            numbers_selected = {
                fg = '#F2AFFF',
                bg = '#021100',
                bold = true,
                italic = true,
            },
            diagnostic = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            diagnostic_visible = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            diagnostic_selected = {
                fg = '#37E0FF',
                bg = '#021100',
                bold = true,
                italic = true,
            },
            hint = {
                fg = '#37E0FF',
                sp = '#FF5540',
                bg = '#021100',
            },
            hint_visible = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            hint_selected = {
                fg = '#37E0FF',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            hint_diagnostic = {
                fg = '#37E0FF',
                sp = '#FF5540',
                bg = '#021100',
            },
            hint_diagnostic_visible = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            hint_diagnostic_selected = {
                fg = '#37E0FF',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            info = {
                fg = '#37E0FF',
                sp = '#FF5540',
                bg = '#021100',
            },
            info_visible = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            info_selected = {
                fg = '#37E0FF',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            info_diagnostic = {
                fg = '#37E0FF',
                sp = '#FF5540',
                bg = '#021100',
            },
            info_diagnostic_visible = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            info_diagnostic_selected = {
                fg = '#37E0FF',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            warning = {
                fg = '#37E0FF',
                sp = '#FF5540',
                bg = '#021100',
            },
            warning_visible = {
                fg = '#37E0FF',
                bg = '#021100',
            },
            warning_selected = {
                fg = '#37E0FF',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            warning_diagnostic = {
                fg = '#37E0FF',
                sp = '#FF5540',
                bg = '#021100',
            },
            warning_diagnostic_visible = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            warning_diagnostic_selected = {
                fg = '#02FF5E',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            error = {
                fg = '#02FF5E',
                bg = '#021100',
                sp = '#FF5540',
            },
            error_visible = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            error_selected = {
                fg = '#02FF5E',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            error_diagnostic = {
                fg = '#02FF5E',
                bg = '#021100',
                sp = '#FF5540',
            },
            error_diagnostic_visible = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            error_diagnostic_selected = {
                fg = '#02FF5E',
                bg = '#021100',
                sp = '#FF5540',
                bold = true,
                italic = true,
            },
            modified = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            modified_visible = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            modified_selected = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            duplicate_selected = {
                fg = '#02FF5E',
                bg = '#021100',
                italic = true,
            },
            duplicate_visible = {
                fg = '#02FF5E',
                bg = '#021100',
                italic = true,
            },
            duplicate = {
                fg = '#02FF5E',
                bg = '#021100',
                italic = true,
            },
            separator_selected = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            separator_visible = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            separator = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            indicator_visible = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            indicator_selected = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            pick_selected = {
                fg = '#02FF5E',
                bg = '#021100',
                bold = true,
                italic = true,
            },
            pick_visible = {
                fg = '#02FF5E',
                bg = '#021100',
                bold = true,
                italic = true,
            },
            pick = {
                fg = '#02FF5E',
                bg = '#021100',
                bold = true,
                italic = true,
            },
            offset_separator = {
                fg = '#02FF5E',
                bg = '#021100',
            },
            trunc_marker = {
                fg = '#02FF5E',
                bg = '#021100',
            }
        };
    })

