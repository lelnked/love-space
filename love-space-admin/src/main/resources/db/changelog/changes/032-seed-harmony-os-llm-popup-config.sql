--liquibase formatted sql

--changeset love-space:032-seed-harmony-os-llm-popup-config
--comment: 预置系统配置 harmony_os_llm_popup（HarmonyOS LLM 弹窗开关），默认开启
INSERT INTO loves_system_config (id, config_key, name, config_value, description, created_at, updated_at)
VALUES (
    '019794b6-b400-7000-8000-000000000032'::uuid,
    'harmony_os_llm_popup',
    'HarmonyOS LLM 弹窗开关',
    '{"enabled": true}'::jsonb,
    '控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗',
    now(),
    now()
)
ON CONFLICT (config_key) DO NOTHING;
--rollback DELETE FROM loves_system_config WHERE config_key = 'harmony_os_llm_popup';
