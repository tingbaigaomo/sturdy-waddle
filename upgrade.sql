-- ============================================
-- 校园快递管理系统 数据库升级脚本
-- 版本: 1.1
-- 日期: 2026-06-01
-- 说明: 新增系统派单机制所需字段
-- ============================================

USE db_ssmwuliumm_g;

-- 1. t_dqorder 表新增 dispatchType 字段
--    0 = 抢单模式, 1 = 系统派单
ALTER TABLE t_dqorder ADD COLUMN dispatchType int(11) DEFAULT 0 COMMENT '派单方式: 0=抢单, 1=系统派单';
