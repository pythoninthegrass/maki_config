maki.setup({
    always_yolo = true,
    ui = {
        theme = "tokyonight",
        show_thinking = false,
    },
    provider = {
        default_model = "aperture/mf/qwen3.8-flash-next-iq4",
    },
    telemetry = {
        enabled = false,
    },
})

maki.api.register_command({
    name = "/quit",
    description = "Alias for /exit",
    handler = function()
        local ok, err = maki.api.run_command("/exit")
        if not ok then
            maki.ui.flash("could not run /exit: " .. err)
        end
    end,
})

