# Code Smells Catalog · 代码异味目录

A comprehensive reference of code smells based on Martin Fowler's *Refactoring* (2nd Edition). Code smells are symptoms of deeper problems—they indicate that something might be wrong with your code's design.<br>本参考资料以 Martin Fowler 的 *Refactoring*（第 2 版）为基础，系统介绍各类代码异味。代码异味是深层问题的外在表现，提示你代码设计可能存在问题。

> "A code smell is a surface indication that usually corresponds to a deeper problem in the system." — Martin Fowler<br>“代码异味是表面迹象，通常对应着系统中更深层的问题。” —— Martin Fowler

---

## 代码膨胀（Bloaters）

Code smells representing something that has grown too large to be handled effectively.<br>代码异味指的是那些变得过于庞大而无法有效处理的状况。

### 过长函数（Long Method）

**Signs / 典型表现**：
- Method exceeds 30-50 lines / 方法超过 30-50 行
- Need to scroll to see the whole method / 需要滚动页面才能看到完整的方法
- Multiple levels of nesting / 多层级嵌套
- Comments explaining what sections do / 需要用注释解释各段代码的作用

**Why it's bad / 问题所在**：
- Hard to understand / 难以理解
- Difficult to test in isolation / 难以单独测试
- Changes have unintended consequences / 变化会产生意想不到的后果
- Duplicate logic hides inside / 重复的逻辑隐藏在其中

**Refactorings / 重构方法**：
- 提炼函数（Extract Method）
- 以查询取代临时变量（Replace Temp with Query）
- 引入参数对象（Introduce Parameter Object）
- Replace Method with Method Object / 将方法替换为方法对象
- 分解条件表达式（Decompose Conditional）

**Example (Before) / 示例（之前）**：
```javascript
function processOrder(order) {
  // Validate order (20 lines) — 校验订单（20 行）
  if (!order.items) throw new Error('No items');
  if (order.items.length === 0) throw new Error('Empty order');
  // ... more validation — 其他校验逻辑

  // Calculate totals (30 lines) — 计算合计（30 行）
  let subtotal = 0;
  for (const item of order.items) {
    subtotal += item.price * item.quantity;
  }
  // ... tax, shipping, discounts — 税费、运费和折扣等

  // Send notifications (20 lines) — 发送通知（20 行）
  // ... email logic — 邮件处理逻辑
}
```

**Example (After) / 示例（之后）**：
```javascript
function processOrder(order) {
  validateOrder(order);
  const totals = calculateOrderTotals(order);
  sendOrderNotifications(order, totals);
  return { order, totals };
}
```

---

### 过大的类（Large Class）

**Signs / 典型表现**：
- Class has many instance variables (>7-10) / 类中有许多实例变量（7-10 个以上）
- Class has many methods (>15-20) / 类拥有许多方法（15-20 种以上）
- Class name is vague (Manager, Handler, Processor)<br>类名含义模糊（如 Manager、Handler、Processor）
- Methods don't use all instance variables / 方法没有使用所有实例变量

**Why it's bad / 问题所在**：
- Violates Single Responsibility Principle / 违反了单一责任原则
- Hard to test / 难以测试
- Changes ripple through unrelated features / 变化会波及到无关的特性上
- Difficult to reuse parts / 难以重新使用部件

**Refactorings / 重构方法**：
- 提炼类（Extract Class）
- Extract Subclass / 提取子类
- Extract Interface / 提取接口

**Detection / 检测**：
```
Lines of code > 300 — 代码行数超过 300
Number of methods > 15 — 方法数超过 15
Number of fields > 10 — 字段数超过 10
```

---

### 基本类型偏执（Primitive Obsession）

**Signs / 典型表现**：
- Using primitives for domain concepts (string for email, int for money)<br>直接用基本类型表示领域概念（例如用字符串表示邮箱地址、用整数表示金额）
- Arrays of primitives instead of objects / 原始类型的数组，而不是对象
- String constants for type codes / 类型代码的字符串常量
- Magic numbers/strings / 魔法数字/字符串

**Why it's bad / 问题所在**：
- No validation at type level / 在类型层面没有验证
- Logic scattered across codebase / 代码库中的逻辑分散各处
- Easy to pass wrong values / 容易输入错误值
- Missing domain concepts / 缺少明确的领域概念

**Refactorings / 重构方法**：
- 以对象取代基本类型（Replace Primitive with Object）
- Replace Type Code with Class / 以类取代类型码
- Replace Type Code with Subclasses / 用子类替换类型代码
- Replace Type Code with State/Strategy / 将类型代码替换为状态/策略

**Example (Before) / 示例（之前）**：
```javascript
const user = {
  email: 'john@example.com',     // Just a string — 仅使用普通字符串
  phone: '1234567890',           // Just a string — 仅使用普通字符串
  status: 'active',              // Magic string — 魔法字符串
  balance: 10050                 // Cents as integer — 用整数表示金额，单位为分
};
```

**Example (After) / 示例（之后）**：
```javascript
const user = {
  email: new Email('john@example.com'),
  phone: new PhoneNumber('1234567890'),
  status: UserStatus.ACTIVE,
  balance: Money.cents(10050)
};
```

---

### 过长参数列表（Long Parameter List）

**Signs / 典型表现**：
- Methods with 4+ parameters / 包含 4 个以上参数的方法
- Parameters that always appear together / 总是同时出现的参数
- Boolean flags changing method behavior / 布尔标志改变方法行为
- Null/undefined passed frequently / “空/未定义”值出现频繁

**Why it's bad / 问题所在**：
- Hard to call correctly / 很难正确调用
- Parameter order confusion / 参数顺序混淆
- Indicates method doing too much / 表明该方法承担的职责过多
- Hard to add new parameters / 难以添加新参数

**Refactorings / 重构方法**：
- 引入参数对象（Introduce Parameter Object）
- Preserve Whole Object / 保留完整对象
- Replace Parameter with Method Call / 用方法调用替换参数
- 移除标记参数（Remove Flag Argument）

**Example (Before) / 示例（之前）**：
```javascript
function createUser(firstName, lastName, email, phone,
                    street, city, state, zip,
                    isAdmin, isActive, createdBy) {
  // ...
}
```

**Example (After) / 示例（之后）**：
```javascript
function createUser(personalInfo, address, options) {
  // personalInfo: { firstName, lastName, email, phone } — 个人信息
  // address: { street, city, state, zip } — 地址信息
  // options: { isAdmin, isActive, createdBy } — 可选设置
}
```

---

### 数据泥团（Data Clumps）

**Signs / 典型表现**：
- Same 3+ fields appear together repeatedly / 相同的 3 个以上字段会反复出现在一起
- Parameters that always travel together / 总是成组出现的参数
- Classes with field subsets belonging together / 多个类包含同一组相关字段

**Why it's bad / 问题所在**：
- Duplicate handling logic / 重复处理逻辑
- Missing abstraction / 缺失的抽象
- Harder to extend / 更难扩展
- Indicates hidden class / 暗示这组数据可以提炼成一个类

**Refactorings / 重构方法**：
- 提炼类（Extract Class）
- 引入参数对象（Introduce Parameter Object）
- Preserve Whole Object / 保留完整对象

**Example / 示例**：
```javascript
// Data clump: (x, y, z) coordinates — 数据泥团：三维坐标
function movePoint(x, y, z, dx, dy, dz) { }
function scalePoint(x, y, z, factor) { }
function distanceBetween(x1, y1, z1, x2, y2, z2) { }

// Extract Point3D class — 提取 Point3D 类
class Point3D {
  constructor(x, y, z) { }
  move(delta) { }
  scale(factor) { }
  distanceTo(other) { }
}
```

---

## Object-Orientation Abusers · 滥用面向对象设计

Smells indicating incomplete or incorrect use of OOP principles.<br>那些表明没有正确或恰当地运用 OOP 原则的迹象。

### 过多的 switch 语句（Switch Statements）

**Signs / 典型表现**：
- Long switch/case or if/else chains / 冗长的 switch/case 或 if/else 分支
- Same switch in multiple places / 同一段 switch 判断出现在多个地方
- Switch on type codes / 根据类型码做 switch 判断
- Adding new cases requires changes everywhere / 新增病例需要到处进行调整

**Why it's bad / 问题所在**：
- Violates Open/Closed Principle / 违反开/闭原则
- Changes ripple to all switch locations / 一次修改会影响所有使用该 switch 的位置
- Hard to extend / 难以扩展
- Often indicates missing polymorphism / 通常表明缺乏多态性

**Refactorings / 重构方法**：
- 以多态取代条件表达式（Replace Conditional with Polymorphism）
- Replace Type Code with Subclasses / 用子类替换类型代码
- Replace Type Code with State/Strategy / 将类型代码替换为状态/策略

**Example (Before) / 示例（之前）**：
```javascript
function calculatePay(employee) {
  switch (employee.type) {
    case 'hourly':
      return employee.hours * employee.rate;
    case 'salaried':
      return employee.salary / 12;
    case 'commissioned':
      return employee.sales * employee.commission;
  }
}
```

**Example (After) / 示例（之后）**：
```javascript
class HourlyEmployee {
  calculatePay() {
    return this.hours * this.rate;
  }
}

class SalariedEmployee {
  calculatePay() {
    return this.salary / 12;
  }
}
```

---

### 临时字段（Temporary Field）

**Signs / 典型表现**：
- Instance variables only used in some methods / 实例变量仅用于某些方法中
- Fields set conditionally / 条件性设置的字段
- Complex initialization for certain cases / 某些情况下的复杂初始化

**Why it's bad / 问题所在**：
- Confusing—field exists but might be null / 令人困惑——该字段存在，但可能为 null
- Hard to understand object state / 难以理解对象状态
- Indicates conditional logic hiding / 表示条件逻辑隐藏

**Refactorings / 重构方法**：
- 提炼类（Extract Class）
- Introduce Null Object / 引入空对象
- Replace Temp Field with Local / 将温度场替换为局部

---

### 被拒绝的遗赠（Refused Bequest）

**Signs / 典型表现**：
- Subclass doesn't use inherited methods/data / 子类不使用继承的方法/数据
- Subclass overrides to do nothing / 子类将继承的方法重写为空操作
- Inheritance used for code reuse, not IS-A relationship<br>继承用于代码复用，而非 IS-A 关系

**Why it's bad / 问题所在**：
- Wrong abstraction / 错误的抽象
- Violates Liskov Substitution Principle / 违反了里斯科替代原则
- Misleading hierarchy / 误导性的等级制度

**Refactorings / 重构方法**：
- Push Down Method/Field / 函数下移/领域
- 以委托取代子类（Replace Subclass with Delegate）
- Replace Inheritance with Delegation / 用委托取代继承

---

### 接口不同的同类（Alternative Classes with Different Interfaces）

**Signs / 典型表现**：
- Two classes that do similar things / 两个功能相似的类
- Different method names for same concept / 相同概念的不同方法名称
- Could be used interchangeably / 可以互换使用

**Why it's bad / 问题所在**：
- Duplicate implementations / 重复实现
- No common interface / 没有通用接口
- Hard to switch between / 难以在两者之间切换

**Refactorings / 重构方法**：
- Rename Method / 重命名方法
- 搬移函数（Move Method）
- Extract Superclass / 提取超类
- Extract Interface / 提取接口

---

## Change Preventers · 妨碍修改的设计

Smells that make changes difficult—changing one thing requires changing many others.<br>这类代码异味会增加修改难度，改动一处就得连带修改许多地方。

### 发散式变化（Divergent Change）

**Signs / 典型表现**：
- One class changed for multiple different reasons<br>由于多种不同原因，有一节课被改了
- Changes in different areas trigger same class edits<br>不同领域的需求变化都要修改同一个类
- Class is a "God class" / 这个类成了无所不管的“上帝类”

**Why it's bad / 问题所在**：
- Violates Single Responsibility / 违反单一职责原则
- High change frequency / 高变化频率
- Merge conflicts / 合并冲突

**Refactorings / 重构方法**：
- 提炼类（Extract Class）
- Extract Superclass / 提取超类
- Extract Subclass / 提取子类

**Example / 示例**：
A `User` class changes for / `User` 类发生了变化：
- Authentication changes / 认证变更
- Profile changes / 形象变化
- Billing changes / 账单变更
- Notification changes / 通知变更

→ Extract: `AuthService`, `ProfileService`, `BillingService`, `NotificationService`<br>→ 提取值：`AuthService`, `ProfileService`, `BillingService`, `NotificationService`

---

### 霰弹式修改（Shotgun Surgery）

**Signs / 典型表现**：
- One change requires edits in many classes / 有一个变化需要在多个课程中进行修改
- Small feature needs touching 10+ files / 小功能需要操作 10 多个文件
- Changes are scattered, hard to find all / 变化分散，很难全部找到

**Why it's bad / 问题所在**：
- Easy to miss a spot / 容易错过要点
- High coupling / 高耦合
- Changes are error-prone / 变化容易出错

**Refactorings / 重构方法**：
- 搬移函数（Move Method）
- 搬移字段（Move Field）
- 内联类（Inline Class）

**Detection / 检测**：
Look for: adding one field requires changes in >5 files.<br>注意：添加一个字段就需要修改超过 5 个文件。

---

### 平行继承体系（Parallel Inheritance Hierarchies）

**Signs / 典型表现**：
- Creating subclass in one hierarchy requires subclass in another<br>在一个层次结构中创建子类时，需要在另一个层次结构中也创建子类
- Class prefixes match (e.g., `DatabaseOrder`, `DatabaseProduct`)<br>类前缀匹配（例如，`DatabaseOrder`、`DatabaseProduct`）

**Why it's bad / 问题所在**：
- Double the maintenance / 将维护工作翻倍
- Coupling between hierarchies / 层级之间的耦合
- Easy to forget one side / 容易忘记一方

**Refactorings / 重构方法**：
- 搬移函数（Move Method）
- 搬移字段（Move Field）
- Eliminate one hierarchy / 消除一个层级

---

## Dispensables · 冗余代码

Something unnecessary that should be removed. / 一些不必要的东西应该被去掉。

### Comments (Excessive) · 过多的注释（Comments）

**Signs / 典型表现**：
- Comments explaining what code does / 解释代码功能的注释
- Commented-out code / 被注释掉的代码
- TODO/FIXME that linger forever / 永远存在着的 TODO/FIXME 问题
- Apologies in comments / 注释中的道歉

**Why it's bad / 问题所在**：
- Comments lie (get out of sync) / 注释错了（不同步了）
- Code should be self-documenting / 代码应该具有自说明性
- Dead code causes confusion / 死代码导致混乱

**Refactorings / 重构方法**：
- Extract Method (name explains what) / 提取方法（名称就说明了其含义）
- Rename (clarity without comments) / 重命名（清晰无注释）
- Remove commented code / 删除被注释的代码
- Introduce Assertion / 引入断言

**Good vs Bad Comments / 好与坏的评价**：
```javascript
// BAD: Explaining what — 反例：只解释做了什么
// Loop through users and check if active — 遍历用户并检查是否活跃
for (const user of users) {
  if (user.status === 'active') { }
}

// GOOD: Explaining why — 正例：解释原因
// Active users only - inactive are handled by cleanup job — 只处理活跃用户，非活跃用户由清理任务处理
const activeUsers = users.filter(u => u.isActive);
```

---

### 重复代码（Duplicate Code）

**Signs / 典型表现**：
- Same code in multiple places / 同一代码出现在多个地方
- Similar code with small variations / 类似的代码，只有微小的差异
- Copy-paste patterns / 复制粘贴模式

**Why it's bad / 问题所在**：
- Bug fixes needed in multiple places / 多个地方需要修复漏洞
- Inconsistency risk / 不一致风险
- Bloated codebase / 臃肿的代码库

**Refactorings / 重构方法**：
- 提炼函数（Extract Method）
- 提炼类（Extract Class）
- Pull Up Method (in hierarchies) / 函数上移（在层次结构中）
- Form Template Method / 塑造模板函数

**Detection Rule / 检测规则**：
Any code duplicated 3+ times should be extracted.<br>任何重复了 3 次以上的代码都应该被提取出来。

---

### 冗余类（Lazy Class）

**Signs / 典型表现**：
- Class doesn't do enough to justify existence / 这个类的职责太少，没必要单独保留
- Wrapper with no added value / 无附加价值的包装材料
- Result of over-engineering / 过度设计的结果

**Why it's bad / 问题所在**：
- Maintenance overhead / 维护费用
- Unnecessary indirection / 不必要的迂回
- Complexity without benefit / 无益的复杂性

**Refactorings / 重构方法**：
- 内联类（Inline Class）
- 折叠继承体系（Collapse Hierarchy）

---

### 死代码（Dead Code）

**Signs / 典型表现**：
- Unreachable code / 无法访问的代码
- Unused variables/methods/classes / 未使用的变量/方法/类
- Commented-out code / 被注释掉的代码
- Code behind impossible conditions / 位于永远不会执行的条件分支中的代码

**Why it's bad / 问题所在**：
- Confusion / 混乱
- Maintenance burden / 维护负担
- Slows down understanding / 减缓了理解过程

**Refactorings / 重构方法**：
- Remove Dead Code / 删除死代码
- Safe Delete / 安全删除

**Detection / 检测**：
```bash
# Look for unused exports — 查找未使用的导出项
# Look for unreferenced functions — 查找未被引用的函数
# IDE "unused" warnings — 查看 IDE 的未使用警告
```

---

### 夸夸其谈的通用性（Speculative Generality）

**Signs / 典型表现**：
- Abstract classes with one subclass / 具有一个子类的抽象类
- Unused parameters "for future use" / 未使用的参数“供将来使用”
- Methods that only delegate / 仅进行委托的方法
- "Framework" for one use case / 一种用例的“框架”

**Why it's bad / 问题所在**：
- Complexity without benefit / 无益的复杂性
- YAGNI (You Ain't Gonna Need It) / YAGNI（你不需要它）
- Harder to understand / 更难理解

**Refactorings / 重构方法**：
- 折叠继承体系（Collapse Hierarchy）
- 内联类（Inline Class）
- Remove Parameter / 移除参数
- Rename Method / 重命名方法

---

## Couplers · 过度耦合

Smells that represent excessive coupling between classes.<br>表示类之间过度耦合的异味。

### 依恋情结（Feature Envy）

**Signs / 典型表现**：
- Method uses more data from another class than its own<br>该方法使用的其他类的数据比自身的数据更多
- Many getter calls to another object / 许多获取器调用另一个对象
- Data and behavior are separated / 数据与行为是分开的

**Why it's bad / 问题所在**：
- Wrong location for behavior / 行为位置错误
- Poor encapsulation / 封装不良
- Hard to maintain / 难以维护

**Refactorings / 重构方法**：
- 搬移函数（Move Method）
- 搬移字段（Move Field）
- Extract Method (then move) / 提炼函数（然后移动）

**Example (Before) / 示例（之前）**：
```javascript
class Order {
  getDiscountedPrice(customer) {
    // Uses customer data heavily — 大量使用客户数据
    if (customer.loyaltyYears > 5) {
      return this.price * customer.discountRate;
    }
    return this.price;
  }
}
```

**Example (After) / 示例（之后）**：
```javascript
class Customer {
  getDiscountedPriceFor(price) {
    if (this.loyaltyYears > 5) {
      return price * this.discountRate;
    }
    return price;
  }
}
```

---

### 狎昵关系（Inappropriate Intimacy）

**Signs / 典型表现**：
- Classes access each other's private parts / 类之间可以访问彼此的私有成员
- Bidirectional references / 双向引用
- Subclasses know too much about parents / 子类过分依赖父类的实现细节

**Why it's bad / 问题所在**：
- High coupling / 高耦合
- Changes cascade / 变化呈连锁反应
- Hard to modify one without other / 很难只修改其中一个而不影响另一个

**Refactorings / 重构方法**：
- 搬移函数（Move Method）
- 搬移字段（Move Field）
- Change Bidirectional to Unidirectional / 将双向改为单向
- 提炼类（Extract Class）
- Hide Delegate / 隐藏委托关系

---

### 过长的消息链（Message Chains）

**Signs / 典型表现**：
- Long chains of method calls: `a.getB().getC().getD().getValue()`<br>长的方法调用链：`a.getB().getC().getD().getValue()`
- Client depends on navigation structure / 客户依赖导航结构
- "Train wreck" code / “列车事故”代码

**Why it's bad / 问题所在**：
- Fragile—any change breaks chain / 脆弱——任何变化都会破坏链条
- Violates Law of Demeter / 违反德米特斯法
- Coupling to structure / 耦合到结构

**Refactorings / 重构方法**：
- Hide Delegate / 隐藏委托关系
- 提炼函数（Extract Method）
- 搬移函数（Move Method）

**Example / 示例**：
```javascript
// Bad: Message chain — 反例：过长的调用链
const managerName = employee.getDepartment().getManager().getName();

// Better: Hide delegation — 改进：隐藏委托关系
const managerName = employee.getManagerName();
```

---

### 中间人（Middle Man）

**Signs / 典型表现**：
- Class that only delegates to another / 只将任务委托给另一个类的类
- Half the methods are delegations / 一半的方法是委托
- No added value / 没有附加值

**Why it's bad / 问题所在**：
- Unnecessary indirection / 不必要的迂回
- Maintenance overhead / 维护费用
- Confusing architecture / 混乱的架构

**Refactorings / 重构方法**：
- Remove Middle Man / 消除中间人
- 内联函数（Inline Method）

---

## Smell Severity Guide · 代码异味严重程度指南

| Severity / 严重程度 | Description / 描述 | Action / 操作 |
|----------|-------------|--------|
| **Critical / 严重** | Blocks development, causes bugs / 阻碍开发或导致错误 | Fix immediately / 立即修复 |
| **High / 高** | Significant maintenance burden / 巨大的维护负担 | Fix in current sprint / 在本次迭代中处理 |
| **Medium / 中** | Noticeable but manageable / 明显但可控制 | Plan for near future / 近期计划 |
| **Low / 低** | Minor inconvenience / 小麻烦 | Fix opportunistically / 有机会时处理 |

---

## Quick Detection Checklist · 快速排查清单

Use this checklist when scanning code: / 在扫描代码时使用此检查清单：

- [ ] Any method > 30 lines? / 任何超过 30 行的方法？
- [ ] Any class > 300 lines? / 任何类超过 300 行吗？
- [ ] Any method with > 4 parameters? / 有超过 4 个参数的方法吗？
- [ ] Any duplicated code blocks? / 有重复的代码块吗？
- [ ] Any switch/case on type codes? / 是否有根据类型码进行判断的 switch/case 语句？
- [ ] Any unused code? / 有未使用的代码吗？
- [ ] Any methods using another class's data heavily? / 是否有方法大量使用其他类的数据？
- [ ] Any long chains of method calls? / 有长的方法调用链吗？
- [ ] Any comments explaining "what" not "why"? / 任何解释“什么”而非“为什么”的注释？
- [ ] Any primitives that should be objects? / 是否有应封装为对象的基本类型？

---

## Further Reading · 延伸阅读

- Fowler, M. (2018). *Refactoring: Improving the Design of Existing Code* (2nd ed.)<br>Fowler, M. (2018). *Refactoring: Improving the Design of Existing Code*(第 2 版)
- Kerievsky, J. (2004). *Refactoring to Patterns*<br>凯里耶夫斯基，J. (2004). 《按模式进行重构》
- Feathers, M. (2004). *Working Effectively with Legacy Code*<br>费尔兹，M. (2004). 《有效处理遗留代码》

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
