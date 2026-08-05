# 书目

Scenario: 添加书目
  Given 系统尚无《Rust 程序设计》
  When 管理员添加《Rust 程序设计》
  Then 书《Rust 程序设计》可借

Scenario: 查询全部书目
  Given 系统有《Rust 程序设计》《领域驱动设计》两本书
  When 查询全部书目
  Then 返回两本书

# 借阅

Scenario: 会员正常借书
  Given 会员 Alice 状态正常,书《Rust 程序设计》可借
  When Alice 借出该书
  Then 书状态变为已借出,应还日为借出日 + 14 天

Scenario: 停借会员不能借书
  Given 会员 Bob 已停借
  When Bob 尝试借书
  Then 借书被拒

Scenario: 超过借阅上限不能借书
  Given 会员 Alice 已在借 5 本
  When Alice 再借一本
  Then 借书被拒

Scenario: 逾期还书产生罚款
  Given 书已借出,应还日为第 15 天
  When 第 20 天归还
  Then 产生罚款 250 分

Scenario: 正常还书释放书
  Given 书已借出
  When 按期归还
  Then 书变可借,无罚款

# 续借

Scenario: 续借延长应还日
  Given 书已借出,应还日为第 15 天
  When 第 10 天续借
  Then 应还日变为第 17 天

Scenario: 超过续借次数不能续借
  Given 已续借 1 次
  When 再次续借
  Then 续借被拒

# 会员

Scenario: 注册会员
  Given 系统无会员 Carol
  When 注册会员 Carol
  Then 会员 Carol 状态正常

Scenario: 罚款累计达阈值自动停借
  Given 会员 Dave 已欠 4800 分
  When 逾期还书产生 200 分罚款
  Then 会员 Dave 停借

# 预约

Scenario: 预约已借出的书
  Given 书《Rust 程序设计》已借出
  When 会员 Alice 预约该书
  Then 预约成功,等待归还

Scenario: 归还后自动借给最早预约者
  Given 书《Rust 程序设计》已借出,Alice 已预约
  When 书被归还
  Then 书自动借给 Alice,应还日为归还日 + 14 天

Scenario: 可借的书不能预约
  Given 书《Rust 程序设计》可借
  When 会员 Alice 预约该书
  Then 预约被拒

Scenario: 停借会员不能预约
  Given 会员 Bob 已停借,书已借出
  When Bob 预约该书
  Then 预约被拒

Scenario: 多个预约按先后顺序
  Given 书已借出,Alice 先预约,Bob 后预约
  When 书被归还
  Then 书借给 Alice,Bob 的预约保持等待

Scenario: 最早预约者不可借时顺延
  Given 书已借出,Alice 已预约但已停借,Bob 已预约
  When 书被归还
  Then 书借给 Bob

# 统计

Scenario: 借出时发布借阅事件
  Given 会员 Alice 借出《Rust 程序设计》
  When 借出成功
  Then 统计系统收到借出事件

Scenario: 归还时发布归还事件
  Given 书被归还
  When 归还成功
  Then 统计系统收到归还事件
