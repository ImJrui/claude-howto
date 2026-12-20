# Refactoring Catalog · 重构手法目录

A curated catalog of refactoring techniques from Martin Fowler's *Refactoring* (2nd Edition). Each refactoring includes motivation, step-by-step mechanics, and examples.<br>本目录精选自 Martin Fowler 的 *Refactoring*（第 2 版）。每种重构手法都附有使用动机、详细步骤和示例。

> "A refactoring is defined by its mechanics—the precise sequence of steps that you follow to carry out the change." — Martin Fowler<br>“重构由它的操作步骤来定义，也就是完成这项修改时要遵循的精确步骤和顺序。” —— Martin Fowler

---

## How to Use This Catalog · 如何使用本目录

1. **Identify the smell** using the code smells reference<br>查阅代码异味参考资料，**识别代码异味**
2. **Find the matching refactoring** in this catalog<br>在本目录中**找到相应的重构手法**
3. **Follow the mechanics** step by step / **按顺序操作**，一步一步完成重构
4. **Test after each step** to ensure behavior is preserved<br>**每完成一步就运行测试**，确保外部行为保持不变

**Golden Rule / 黄金法则**：If any step takes more than 10 minutes, break it into smaller steps.<br>如果任何步骤需要超过 10 分钟，就将其分成更小的步骤。

---

## Most Common Refactorings · 最常见的重构方式

### 提炼函数（Extract Method）

**When to use / 适用场景**：Long method, duplicate code, need to name a concept<br>方法过长、代码重复，或需要为某个概念命名

**Motivation / 重构动机**：Turn a code fragment into a method whose name explains the purpose.<br>将代码片段转化为一个方法，该方法的名称能说明其用途。

**Mechanics / 操作步骤**：
1. Create a new method named for what it does (not how)<br>创建一个以其功能命名的新方法（而不是其方式）
2. Copy the code fragment into the new method / 将代码片段复制到新方法中
3. Scan for local variables used in the fragment / 扫描该片段中使用的局部变量
4. Pass local variables as parameters (or declare in method)<br>将局部变量作为参数传递（或在方法中声明）
5. Handle return values appropriately / 妥善处理返回值
6. Replace the original fragment with a call to the new method<br>用新方法的调用替换原来的片段
7. Test / 测试

**Before / 修改前**：
```javascript
function printOwing(invoice) {
  let outstanding = 0;

  console.log("***********************");
  console.log("**** Customer Owes ****");
  console.log("***********************");

  // Calculate outstanding — 计算未付金额
  for (const order of invoice.orders) {
    outstanding += order.amount;
  }

  // Print details — 打印详情
  console.log(`name: ${invoice.customer}`);
  console.log(`amount: ${outstanding}`);
}
```

**After / 修改后**：
```javascript
function printOwing(invoice) {
  printBanner();
  const outstanding = calculateOutstanding(invoice);
  printDetails(invoice, outstanding);
}

function printBanner() {
  console.log("***********************");
  console.log("**** Customer Owes ****");
  console.log("***********************");
}

function calculateOutstanding(invoice) {
  return invoice.orders.reduce((sum, order) => sum + order.amount, 0);
}

function printDetails(invoice, outstanding) {
  console.log(`name: ${invoice.customer}`);
  console.log(`amount: ${outstanding}`);
}
```

---

### 内联函数（Inline Method）

**When to use / 适用场景**：Method body is as clear as its name, excessive delegation<br>方法体本身就很清晰，没必要过度委托

**Motivation / 重构动机**：Remove needless indirection when the method doesn't add value.<br>当该方法没有增加价值时，就去掉不必要的迂回。

**Mechanics / 操作步骤**：
1. Check that the method isn't polymorphic / 确认该方法不是多态的
2. Find all calls to the method / 找出所有对该方法的调用
3. Replace each call with the method body / 将每个调用替换为方法体
4. Test after each replacement / 每次更换后都进行测试
5. Remove the method definition / 移除方法定义

**Before / 修改前**：
```javascript
function getRating(driver) {
  return moreThanFiveLateDeliveries(driver) ? 2 : 1;
}

function moreThanFiveLateDeliveries(driver) {
  return driver.numberOfLateDeliveries > 5;
}
```

**After / 修改后**：
```javascript
function getRating(driver) {
  return driver.numberOfLateDeliveries > 5 ? 2 : 1;
}
```

---

### 提炼变量（Extract Variable）

**When to use / 适用场景**：Complex expression that is hard to understand / 难以理解的复杂表达

**Motivation / 重构动机**：Give a name to a piece of a complex expression.<br>给一个复杂的表达式的一部分起个名字。

**Mechanics / 操作步骤**：
1. Ensure the expression has no side effects / 确保该表达没有副作用
2. Declare an immutable variable / 声明一个不可变变量
3. Set it to the result of the expression (or part)<br>将其设置为表达式（或部分）的结果
4. Replace the original expression with the variable / 用变量替换原表达式
5. Test / 测试

**Before / 修改前**：
```javascript
return order.quantity * order.itemPrice -
  Math.max(0, order.quantity - 500) * order.itemPrice * 0.05 +
  Math.min(order.quantity * order.itemPrice * 0.1, 100);
```

**After / 修改后**：
```javascript
const basePrice = order.quantity * order.itemPrice;
const quantityDiscount = Math.max(0, order.quantity - 500) * order.itemPrice * 0.05;
const shipping = Math.min(basePrice * 0.1, 100);
return basePrice - quantityDiscount + shipping;
```

---

### 内联变量（Inline Variable）

**When to use / 适用场景**：Variable name doesn't communicate more than the expression<br>变量名并没有比表达式传达更多的信息

**Motivation / 重构动机**：Remove unnecessary indirection. / 消除不必要的迂回。

**Mechanics / 操作步骤**：
1. Check that the right-hand side has no side effects / 检查右侧是否没有副作用
2. If variable isn't immutable, make it so and test<br>如果变量不是不可变的，那就使其不可变，并进行测试
3. Find the first reference and replace with the expression<br>找到第一个引用，然后用该表达式替换它
4. Test / 测试
5. Repeat for all references / 对所有参考文献重复
6. Remove the declaration and assignment / 删除声明和赋值
7. Test / 测试

---

### 变量改名（Rename Variable）

**When to use / 适用场景**：Name doesn't clearly communicate purpose / 名称无法清晰表明用途

**Motivation / 重构动机**：Good names are crucial for clean code. / 好的名称对代码整洁至关重要。

**Mechanics / 操作步骤**：
1. If variable is widely used, consider encapsulating<br>如果变量被广泛使用，考虑将其封装起来
2. Find all references / 找出所有参考文献
3. Change each reference / 更改每个引用
4. Test / 测试

**Tips / 提示**：
- Use intention-revealing names / 使用能揭示意图的名称
- Avoid abbreviations / 避免缩写
- Use domain terminology / 使用领域术语

```javascript
// Bad — 反例
const d = 30;
const x = users.filter(u => u.a);

// Good — 正例
const daysSinceLastLogin = 30;
const activeUsers = users.filter(user => user.isActive);
```

---

### 改变函数声明（Change Function Declaration）

**When to use / 适用场景**：Function name doesn't explain purpose, parameters need change<br>函数名无法说明其用途，参数需要修改

**Motivation / 重构动机**：Good function names make code self-documenting. / 好的函数名能让代码具有自说明性。

**Mechanics (Simple) / 机制（简单版）**：
1. Remove parameters not needed / 移除不需要的参数
2. Change the name / 更改名称
3. Add parameters needed / 添加所需的参数
4. Test / 测试

**Mechanics (Migration - for complex changes) / 机制（迁移——用于复杂变化）**：
1. If removing parameter, make sure it's not used / 如果删除参数，请确保它没有被使用
2. Create new function with desired declaration / 创建具有所需声明的新函数
3. Have old function call new function / 使用旧函数调用新函数
4. Test / 测试
5. Change callers to use new function / 修改调用方，使其使用新函数
6. Test after each / 每次测试后
7. Remove old function / 移除旧功能

**Before / 修改前**：
```javascript
function circum(radius) {
  return 2 * Math.PI * radius;
}
```

**After / 修改后**：
```javascript
function circumference(radius) {
  return 2 * Math.PI * radius;
}
```

---

### 封装变量（Encapsulate Variable）

**When to use / 适用场景**：Direct access to data from multiple places / 直接访问来自多个地方的数据

**Motivation / 重构动机**：Provide a clear access point for data manipulation. / 提供清晰的数据操作入口。

**Mechanics / 操作步骤**：
1. Create getter and setter functions / 创建 getter 和 setter 函数
2. Find all references / 找出所有参考文献
3. Replace reads with getter / 用获取器替换读取操作
4. Replace writes with setter / 用 setter 替代写入操作
5. Test after each change / 每次修改后都进行测试
6. Restrict visibility of the variable / 限制变量的可见性

**Before / 修改前**：
```javascript
let defaultOwner = { firstName: "Martin", lastName: "Fowler" };

// Used in many places — 在多处使用
spaceship.owner = defaultOwner;
```

**After / 修改后**：
```javascript
let defaultOwnerData = { firstName: "Martin", lastName: "Fowler" };

function defaultOwner() { return defaultOwnerData; }
function setDefaultOwner(arg) { defaultOwnerData = arg; }

spaceship.owner = defaultOwner();
```

---

### 引入参数对象（Introduce Parameter Object）

**When to use / 适用场景**：Several parameters that frequently go together / 经常同时出现的几个参数

**Motivation / 重构动机**：Group data that naturally belongs together. / 自然属于同一组的数据。

**Mechanics / 操作步骤**：
1. Create a new class/structure for the grouped parameters<br>为分组参数创建新的类/结构
2. Test / 测试
3. Use Change Function Declaration to add the new object<br>使用“更改函数声明”来添加新对象
4. Test / 测试
5. For each parameter in the group, remove it from the function and use the new object<br>对于该组中的每个参数，将其从函数中移除，然后使用新的对象
6. Test after each / 每次测试后

**Before / 修改前**：
```javascript
function amountInvoiced(startDate, endDate) { ... }
function amountReceived(startDate, endDate) { ... }
function amountOverdue(startDate, endDate) { ... }
```

**After / 修改后**：
```javascript
class DateRange {
  constructor(start, end) {
    this.start = start;
    this.end = end;
  }
}

function amountInvoiced(dateRange) { ... }
function amountReceived(dateRange) { ... }
function amountOverdue(dateRange) { ... }
```

---

### 函数组合成类（Combine Functions into Class）

**When to use / 适用场景**：Several functions operate on the same data / 多个功能作用于相同的数据

**Motivation / 重构动机**：Group functions with the data they operate on. / 小组根据其所处理的数据进行运作。

**Mechanics / 操作步骤**：
1. Apply Encapsulate Record to the common data / 将封装记录应用于通用数据
2. Move each function into the class / 将每个函数移到类中
3. Test after each move / 每次移动后都进行测试
4. Replace data arguments with uses of class fields / 直接使用类字段，省去相应的数据参数

**Before / 修改前**：
```javascript
function base(reading) { ... }
function taxableCharge(reading) { ... }
function calculateBaseCharge(reading) { ... }
```

**After / 修改后**：
```javascript
class Reading {
  constructor(data) { this._data = data; }

  get base() { ... }
  get taxableCharge() { ... }
  get calculateBaseCharge() { ... }
}
```

---

### 拆分阶段（Split Phase）

**When to use / 适用场景**：Code deals with two different things / 代码涉及两件不同的事情

**Motivation / 重构动机**：Separate code into distinct phases with clear boundaries.<br>将代码划分为具有清晰边界的独立阶段。

**Mechanics / 操作步骤**：
1. Create a second function for the second phase / 为第二阶段创建第二个函数
2. Test / 测试
3. Introduce an intermediate data structure between phases<br>引入一个介于各阶段之间的中间数据结构
4. Test / 测试
5. Extract first phase into its own function / 将第一阶段提取为独立函数
6. Test / 测试

**Before / 修改前**：
```javascript
function priceOrder(product, quantity, shippingMethod) {
  const basePrice = product.basePrice * quantity;
  const discount = Math.max(quantity - product.discountThreshold, 0)
    * product.basePrice * product.discountRate;
  const shippingPerCase = (basePrice > shippingMethod.discountThreshold)
    ? shippingMethod.discountedFee : shippingMethod.feePerCase;
  const shippingCost = quantity * shippingPerCase;
  return basePrice - discount + shippingCost;
}
```

**After / 修改后**：
```javascript
function priceOrder(product, quantity, shippingMethod) {
  const priceData = calculatePricingData(product, quantity);
  return applyShipping(priceData, shippingMethod);
}

function calculatePricingData(product, quantity) {
  const basePrice = product.basePrice * quantity;
  const discount = Math.max(quantity - product.discountThreshold, 0)
    * product.basePrice * product.discountRate;
  return { basePrice, quantity, discount };
}

function applyShipping(priceData, shippingMethod) {
  const shippingPerCase = (priceData.basePrice > shippingMethod.discountThreshold)
    ? shippingMethod.discountedFee : shippingMethod.feePerCase;
  const shippingCost = priceData.quantity * shippingPerCase;
  return priceData.basePrice - priceData.discount + shippingCost;
}
```

---

## Moving Features · 搬移特性

### 搬移函数（Move Method）

**When to use / 适用场景**：Method uses more features of another class than its own<br>该方法使用了另一个类更多的特性，而不是自身拥有的特性

**Motivation / 重构动机**：Put functions with the data they use most. / 将函数与它们使用最频繁的数据一起使用。

**Mechanics / 操作步骤**：
1. Examine all program elements used by method in its class<br>检查该方法的类中使用的所有程序元素
2. Check if method is polymorphic / 检查该方法是否为多态的
3. Copy method to target class / 复制到目标类的方法
4. Adjust for new context / 适应新的环境
5. Make original method delegate to target / 将原始方法委托给目标对象
6. Test / 测试
7. Consider removing original method / 考虑删除原始方法

---

### 搬移字段（Move Field）

**When to use / 适用场景**：Field is used more by another class / 另一个类更频繁地使用该字段

**Motivation / 重构动机**：Keep data with the functions that use it. / 使用数据的功能时保留数据。

**Mechanics / 操作步骤**：
1. Encapsulate the field if not already / 如果该字段尚未封装，先将其封装
2. Test / 测试
3. Create field in target / 在目标中创建字段
4. Update references to use target field / 更新引用以使用目标字段
5. Test / 测试
6. Remove original field / 删除原始字段

---

### 搬移语句到函数（Move Statements into Function）

**When to use / 适用场景**：Same code always appears with a function call / 相同的代码总是伴随着函数调用出现

**Motivation / 重构动机**：Remove duplication by moving repeated code into the function.<br>通过将重复代码移到函数中来消除重复。

**Mechanics / 操作步骤**：
1. Extract the repeated code into a function if not already<br>如果还没有的话，把重复的代码提取到一个函数中
2. Move statements into that function / 将语句放入那个函数中
3. Test / 测试
4. If callers no longer need standalone statements, remove them<br>如果来电者不再需要独立的声明，就将其删除

---

### 搬移语句到调用者（Move Statements to Callers）

**When to use / 适用场景**：Common behavior varies between callers / 不同来电者的行为各不相同

**Motivation / 重构动机**：When behavior needs to differ, move it out of the function.<br>当行为需要改变时，将其从功能中分离出来。

**Mechanics / 操作步骤**：
1. Use Extract Method on the code to move / 对代码使用提炼函数来移动
2. Use Inline Method on the original function / 对原函数使用内联方法
3. Remove the now-inlined call / 移除现在内嵌的调用
4. Move extracted code to each caller / 将提取的代码移动到每个调用者处
5. Test / 测试

---

## Organizing Data · 组织数据

### 以对象取代基本类型（Replace Primitive with Object）

**When to use / 适用场景**：Data item needs more behavior than simple value<br>数据项需要更多行为，而不仅仅是简单的值

**Motivation / 重构动机**：Encapsulate data with its behavior. / 将数据与其行为封装起来。

**Mechanics / 操作步骤**：
1. Apply Encapsulate Variable / 应用封装变量
2. Create a simple value class / 创建一个简单的值类
3. Change the setter to create a new instance / 更换设置器以创建新实例
4. Change the getter to return the value / 将获取器改为返回值
5. Test / 测试
6. Add richer behavior to the new class / 为新类添加更丰富的功能

**Before / 修改前**：
```javascript
class Order {
  constructor(data) {
    this.priority = data.priority; // string: "high", "rush", etc. — 用字符串表示优先级
  }
}

// Usage — 用法
if (order.priority === "high" || order.priority === "rush") { ... }
```

**After / 修改后**：
```javascript
class Priority {
  constructor(value) {
    if (!Priority.legalValues().includes(value))
      throw new Error(`Invalid priority: ${value}`);
    this._value = value;
  }

  static legalValues() { return ['low', 'normal', 'high', 'rush']; }
  get value() { return this._value; }

  higherThan(other) {
    return Priority.legalValues().indexOf(this._value) >
           Priority.legalValues().indexOf(other._value);
  }
}

// Usage — 用法
if (order.priority.higherThan(new Priority("normal"))) { ... }
```

---

### 以查询取代临时变量（Replace Temp with Query）

**When to use / 适用场景**：Temporary variable holds result of an expression / 临时变量保存着表达式的结果

**Motivation / 重构动机**：Make the code clearer by extracting the expression into a function.<br>将表达式提取到函数中，使代码更清晰。

**Mechanics / 操作步骤**：
1. Check that the variable is assigned only once / 确保该变量只被赋值一次
2. Extract the assignment's right-hand side into a method<br>将任务右侧的内容提取到某个方法中
3. Replace references to the temp with the method call<br>将对临时值的引用替换为方法调用
4. Test / 测试
5. Remove the temp declaration and assignment / 删除临时声明和赋值

**Before / 修改前**：
```javascript
const basePrice = this._quantity * this._itemPrice;
if (basePrice > 1000) {
  return basePrice * 0.95;
} else {
  return basePrice * 0.98;
}
```

**After / 修改后**：
```javascript
get basePrice() {
  return this._quantity * this._itemPrice;
}

// In the method — 方法内部
if (this.basePrice > 1000) {
  return this.basePrice * 0.95;
} else {
  return this.basePrice * 0.98;
}
```

---

## Simplifying Conditional Logic · 简化条件逻辑

### 分解条件表达式（Decompose Conditional）

**When to use / 适用场景**：Complex conditional (if-then-else) statement / 复杂的条件语句（如果-那么-否则）

**Motivation / 重构动机**：Make the intention clear by extracting conditions and actions.<br>通过明确条件和行动来明确意图。

**Mechanics / 操作步骤**：
1. Apply Extract Method on the condition / 对条件应用提炼函数
2. Apply Extract Method on the then-branch / 对当时的分支采用提炼函数处理
3. Apply Extract Method on the else-branch (if present)<br>对其他分支（如果存在）应用提炼函数

**Before / 修改前**：
```javascript
if (!aDate.isBefore(plan.summerStart) && !aDate.isAfter(plan.summerEnd)) {
  charge = quantity * plan.summerRate;
} else {
  charge = quantity * plan.regularRate + plan.regularServiceCharge;
}
```

**After / 修改后**：
```javascript
if (isSummer(aDate, plan)) {
  charge = summerCharge(quantity, plan);
} else {
  charge = regularCharge(quantity, plan);
}

function isSummer(date, plan) {
  return !date.isBefore(plan.summerStart) && !date.isAfter(plan.summerEnd);
}

function summerCharge(quantity, plan) {
  return quantity * plan.summerRate;
}

function regularCharge(quantity, plan) {
  return quantity * plan.regularRate + plan.regularServiceCharge;
}
```

---

### 合并条件表达式（Consolidate Conditional Expression）

**When to use / 适用场景**：Multiple conditions with the same result / 多种情况都产生相同的结果

**Motivation / 重构动机**：Make it clear that conditions are a single check. / 明确说明条件是一个单一检查。

**Mechanics / 操作步骤**：
1. Verify no side effects in conditions / 确认在相关情况下没有副作用
2. Combine conditions using `and` or `or` / 使用 `and` 或 `or` 组合条件
3. Consider Extract Method on the combined condition / 在综合条件下考虑提炼函数

**Before / 修改前**：
```javascript
if (employee.seniority < 2) return 0;
if (employee.monthsDisabled > 12) return 0;
if (employee.isPartTime) return 0;
```

**After / 修改后**：
```javascript
if (isNotEligibleForDisability(employee)) return 0;

function isNotEligibleForDisability(employee) {
  return employee.seniority < 2 ||
         employee.monthsDisabled > 12 ||
         employee.isPartTime;
}
```

---

### 以卫语句取代嵌套条件表达式（Replace Nested Conditional with Guard Clauses）

**When to use / 适用场景**：Deeply nested conditionals making flow hard to follow<br>深层嵌套的条件语句使得流程难以理解

**Motivation / 重构动机**：Use guard clauses for special cases, keeping normal flow clear.<br>针对特殊情况使用保护条款，同时保持正常流程清晰。

**Mechanics / 操作步骤**：
1. Find the special case conditions / 找出特殊情况条件
2. Replace them with guard clauses that return early<br>用那些能提前返回的约束条款来替换它们
3. Test after each change / 每次修改后都进行测试

**Before / 修改前**：
```javascript
function payAmount(employee) {
  let result;
  if (employee.isSeparated) {
    result = { amount: 0, reasonCode: "SEP" };
  } else {
    if (employee.isRetired) {
      result = { amount: 0, reasonCode: "RET" };
    } else {
      result = calculateNormalPay(employee);
    }
  }
  return result;
}
```

**After / 修改后**：
```javascript
function payAmount(employee) {
  if (employee.isSeparated) return { amount: 0, reasonCode: "SEP" };
  if (employee.isRetired) return { amount: 0, reasonCode: "RET" };
  return calculateNormalPay(employee);
}
```

---

### 以多态取代条件表达式（Replace Conditional with Polymorphism）

**When to use / 适用场景**：Switch/case based on type, conditional logic varying by type<br>switch/case 或其他条件逻辑随类型而变化

**Motivation / 重构动机**：Let objects handle their own behavior. / 让对象处理它们自己的行为。

**Mechanics / 操作步骤**：
1. Create class hierarchy (if not exists) / 创建类层次结构（如果不存在）
2. Use Factory Function for object creation / 使用工厂函数进行对象创建
3. Move conditional logic into superclass method / 将条件逻辑移到父类方法中
4. Create subclass method for each case / 为每种情况创建子类方法
5. Remove original conditional / 移除原始条件

**Before / 修改前**：
```javascript
function plumages(birds) {
  return birds.map(b => plumage(b));
}

function plumage(bird) {
  switch (bird.type) {
    case 'EuropeanSwallow':
      return "average";
    case 'AfricanSwallow':
      return (bird.numberOfCoconuts > 2) ? "tired" : "average";
    case 'NorwegianBlueParrot':
      return (bird.voltage > 100) ? "scorched" : "beautiful";
    default:
      return "unknown";
  }
}
```

**After / 修改后**：
```javascript
class Bird {
  get plumage() { return "unknown"; }
}

class EuropeanSwallow extends Bird {
  get plumage() { return "average"; }
}

class AfricanSwallow extends Bird {
  get plumage() {
    return (this.numberOfCoconuts > 2) ? "tired" : "average";
  }
}

class NorwegianBlueParrot extends Bird {
  get plumage() {
    return (this.voltage > 100) ? "scorched" : "beautiful";
  }
}

function createBird(data) {
  switch (data.type) {
    case 'EuropeanSwallow': return new EuropeanSwallow(data);
    case 'AfricanSwallow': return new AfricanSwallow(data);
    case 'NorwegianBlueParrot': return new NorwegianBlueParrot(data);
    default: return new Bird(data);
  }
}
```

---

### Introduce Special Case (Null Object) · 引入特例（Introduce Special Case，Null Object）

**When to use / 适用场景**：Repeated null checks for special cases / 对特殊情况进行多次空值检查

**Motivation / 重构动机**：Return a special object that handles the special case.<br>返回一个处理特殊情况的特殊对象。

**Mechanics / 操作步骤**：
1. Create special case class with expected interface / 创建具有预期接口的特殊案例类
2. Add isSpecialCase check / 添加 isSpecialCase 检查
3. Introduce factory method / 引入工厂方法
4. Replace null checks with special case object usage<br>用特殊案例对象的使用来替代空值检查
5. Test / 测试

**Before / 修改前**：
```javascript
const customer = site.customer;
// ... many places checking — 多处都要进行检查
if (customer === "unknown") {
  customerName = "occupant";
} else {
  customerName = customer.name;
}
```

**After / 修改后**：
```javascript
class UnknownCustomer {
  get name() { return "occupant"; }
  get billingPlan() { return registry.defaultPlan; }
}

// Factory method — 工厂方法
function customer(site) {
  return site.customer === "unknown"
    ? new UnknownCustomer()
    : site.customer;
}

// Usage - no null checks needed — 用法：无需检查空值
const customerName = customer.name;
```

---

## Refactoring APIs · 重构 API

### 将查询函数与修改函数分离（Separate Query from Modifier）

**When to use / 适用场景**：Function both returns a value and has side effects<br>该函数既返回值，又会产生副作用

**Motivation / 重构动机**：Make it clear which operations have side effects. / 明确哪些操作有副作用。

**Mechanics / 操作步骤**：
1. Create a new query function / 创建新的查询函数
2. Copy original function's return logic / 复制原函数的返回逻辑
3. Modify original to return void / 修改原代码以返回空值
4. Replace calls that use return value / 替换使用返回值的调用
5. Test / 测试

**Before / 修改前**：
```javascript
function alertForMiscreant(people) {
  for (const p of people) {
    if (p === "Don") {
      setOffAlarms();
      return "Don";
    }
    if (p === "John") {
      setOffAlarms();
      return "John";
    }
  }
  return "";
}
```

**After / 修改后**：
```javascript
function findMiscreant(people) {
  for (const p of people) {
    if (p === "Don") return "Don";
    if (p === "John") return "John";
  }
  return "";
}

function alertForMiscreant(people) {
  if (findMiscreant(people) !== "") setOffAlarms();
}
```

---

### 函数参数化（Parameterize Function）

**When to use / 适用场景**：Several functions doing similar things with different values<br>几个具有不同功能但执行相似操作的程序

**Motivation / 重构动机**：Remove duplication by adding a parameter. / 通过添加参数来消除重复。

**Mechanics / 操作步骤**：
1. Select one function / 选择一个函数
2. Add parameter for the varying literal / 添加用于不同字面量的参数
3. Change body to use the parameter / 改变身体以使用该参数
4. Test / 测试
5. Change callers to use the parameterized version / 要求来电者使用参数化版本
6. Remove now-unused functions / 移除不再使用的函数

**Before / 修改前**：
```javascript
function tenPercentRaise(person) {
  person.salary = person.salary * 1.10;
}

function fivePercentRaise(person) {
  person.salary = person.salary * 1.05;
}
```

**After / 修改后**：
```javascript
function raise(person, factor) {
  person.salary = person.salary * (1 + factor);
}

// Usage — 用法
raise(person, 0.10);
raise(person, 0.05);
```

---

### 移除标记参数（Remove Flag Argument）

**When to use / 适用场景**：Boolean parameter that changes function behavior / 布尔参数，用于改变功能行为

**Motivation / 重构动机**：Make the behavior explicit through separate functions.<br>通过独立函数来明确行为。

**Mechanics / 操作步骤**：
1. Create explicit function for each flag value / 为每个标志值创建显式函数
2. Replace each call with appropriate new function / 用合适的新函数替换每个调用
3. Test after each change / 每次修改后都进行测试
4. Remove original function / 取消原有功能

**Before / 修改前**：
```javascript
function bookConcert(customer, isPremium) {
  if (isPremium) {
    // premium booking logic — 高级预订逻辑
  } else {
    // regular booking logic — 普通预订逻辑
  }
}

bookConcert(customer, true);
bookConcert(customer, false);
```

**After / 修改后**：
```javascript
function bookPremiumConcert(customer) {
  // premium booking logic — 高级预订逻辑
}

function bookRegularConcert(customer) {
  // regular booking logic — 普通预订逻辑
}

bookPremiumConcert(customer);
bookRegularConcert(customer);
```

---

## Dealing with Inheritance · 处理继承关系

### 函数上移（Pull Up Method）

**When to use / 适用场景**：Same method in multiple subclasses / 相同的方法适用于多个子类

**Motivation / 重构动机**：Remove duplication in class hierarchy. / 消除类层次结构中的重复内容。

**Mechanics / 操作步骤**：
1. Inspect methods to ensure they are identical / 检查方法以确保它们完全一致
2. Check signatures are the same / 签名检查结果相同
3. Create new method in superclass / 在父类中创建新方法
4. Copy body from one subclass / 从一个子类复制主体内容
5. Delete one subclass method, test / 删除一个子类方法，进行测试
6. Delete other subclass methods, test each / 删除其他子类方法，逐一测试

---

### 函数下移（Push Down Method）

**When to use / 适用场景**：Behavior relevant only to a subset of subclasses / 仅与部分子类相关的行为

**Motivation / 重构动机**：Put method where it's used. / 使用它的方式。

**Mechanics / 操作步骤**：
1. Copy method to each subclass that needs it / 将方法复制到每个需要它的子类上
2. Remove method from superclass / 从父类移除方法
3. Test / 测试
4. Remove from subclasses that don't need it / 从不需要它的子类中移除
5. Test / 测试

---

### 以委托取代子类（Replace Subclass with Delegate）

**When to use / 适用场景**：Inheritance is being used incorrectly, need more flexibility<br>继承方式被使用不当，需要更多灵活性

**Motivation / 重构动机**：Prefer composition over inheritance when appropriate.<br>在适当的情况下，优先选择组合而非继承。

**Mechanics / 操作步骤**：
1. Create empty class for delegate / 为委托创建空类
2. Add field to host class holding delegate / 在宿主类中添加一个保存委托对象的字段
3. Create constructor for delegate, called from host<br>为委托创建构造函数，由宿主调用
4. Move features to delegate / 将功能移交给代理
5. Test after each move / 每次移动后都进行测试
6. Replace inheritance with delegation / 用委托取代继承机制

---

## 提炼类（Extract Class）

**When to use / 适用场景**：Large class with multiple responsibilities / 类过大，承担多项职责

**Motivation / 重构动机**：Split class to maintain single responsibility. / 拆分类以保持单一职责。

**Mechanics / 操作步骤**：
1. Decide how to split responsibilities / 决定如何分配责任
2. Create new class / 创建新类
3. Move field from original to new class / 将字段从原始类移动到新类
4. Test / 测试
5. Move methods from original to new class / 将方法从原始类移动到新类
6. Test after each move / 每次移动后都进行测试
7. Review and rename both classes / 审查并重新命名这两个类
8. Decide how to expose new class / 决定如何引入新类

**Before / 修改前**：
```javascript
class Person {
  get name() { return this._name; }
  set name(arg) { this._name = arg; }
  get officeAreaCode() { return this._officeAreaCode; }
  set officeAreaCode(arg) { this._officeAreaCode = arg; }
  get officeNumber() { return this._officeNumber; }
  set officeNumber(arg) { this._officeNumber = arg; }

  get telephoneNumber() {
    return `(${this._officeAreaCode}) ${this._officeNumber}`;
  }
}
```

**After / 修改后**：
```javascript
class Person {
  constructor() {
    this._telephoneNumber = new TelephoneNumber();
  }
  get name() { return this._name; }
  set name(arg) { this._name = arg; }
  get telephoneNumber() { return this._telephoneNumber.toString(); }
  get officeAreaCode() { return this._telephoneNumber.areaCode; }
  set officeAreaCode(arg) { this._telephoneNumber.areaCode = arg; }
}

class TelephoneNumber {
  get areaCode() { return this._areaCode; }
  set areaCode(arg) { this._areaCode = arg; }
  get number() { return this._number; }
  set number(arg) { this._number = arg; }
  toString() { return `(${this._areaCode}) ${this._number}`; }
}
```

---

## Quick Reference: Smell to Refactoring · 速查表：从代码异味到重构手法

| Code Smell / 代码异味 | Primary Refactoring / 初级重构 | Alternative / 替代方案 |
|------------|-------------------|-------------|
| 过长函数（Long Method） | 提炼函数（Extract Method） | 以查询取代临时变量（Replace Temp with Query） |
| 重复代码（Duplicate Code） | 提炼函数（Extract Method） | 函数上移（Pull Up Method） |
| 过大的类（Large Class） | 提炼类（Extract Class） | Extract Subclass / 提取子类 |
| 过长参数列表（Long Parameter List） | 引入参数对象（Introduce Parameter Object） | Preserve Whole Object / 保留完整对象 |
| 依恋情结（Feature Envy） | 搬移函数（Move Method） | Extract Method + Move / 提取方法 + 移动 |
| 数据泥团（Data Clumps） | 提炼类（Extract Class） | 引入参数对象（Introduce Parameter Object） |
| 基本类型偏执（Primitive Obsession） | 以对象取代基本类型（Replace Primitive with Object） | Replace Type Code / 替换类型代码 |
| 过多的 switch 语句（Switch Statements） | 以多态取代条件表达式（Replace Conditional with Polymorphism） | Replace Type Code / 替换类型代码 |
| 临时字段（Temporary Field） | 提炼类（Extract Class） | Introduce Null Object / 引入空对象 |
| 过长的消息链（Message Chains） | Hide Delegate / 隐藏委托关系 | 提炼函数（Extract Method） |
| 中间人（Middle Man） | Remove Middle Man / 消除中间人 | 内联函数（Inline Method） |
| 发散式变化（Divergent Change） | 提炼类（Extract Class） | 拆分阶段（Split Phase） |
| 霰弹式修改（Shotgun Surgery） | 搬移函数（Move Method） | 内联类（Inline Class） |
| 死代码（Dead Code） | Remove Dead Code / 删除死代码 | - |
| 夸夸其谈的通用性（Speculative Generality） | 折叠继承体系（Collapse Hierarchy） | 内联类（Inline Class） |

---

## Further Reading · 延伸阅读

- Fowler, M. (2018). *Refactoring: Improving the Design of Existing Code* (2nd ed.)<br>Fowler, M. (2018). *Refactoring: Improving the Design of Existing Code*(第 2 版)
- Online catalog / 在线目录：https://refactoring.com/catalog/

---

**Last Updated / 最后更新**：2026 年 8 月 4 日
**Claude Code Version / Claude Code 版本**：2.1.220
**Sources / 参考来源**
- https://code.claude.com/docs/en/skills
**Compatible Models / 兼容模型**：Claude Fable 5.2, Claude Fable 5.1, Claude Fable 5, Claude Opus 5.5, Claude Opus 5, Claude Sonnet 5.5, Claude Sonnet 5, Claude Sonnet 4.6, Claude Opus 4.8, Claude Haiku 5.5, Claude Haiku 4.5
