### Title: X86/64 ALP to Convert 4-Digit Hex Number to Equivalent BCD Number

## 1. Student Information

* **Name:** Shinde Veena Vinod
* **Roll No.:** CO2137
* **Title:** Write X86/64 ALP to convert a 4-digit Hex number into its equivalent BCD number.

---

# 2. Objective

To write an **X86/64 Assembly Language Program (ALP)** that accepts a **4-digit hexadecimal number** from the user and converts it into its **equivalent BCD (Binary Coded Decimal) number**.

---

# 3. Problem Statement

Create an assembly program that:

1. Accepts a **4-digit hexadecimal number** from the user.
2. Converts the **ASCII hex digits into an actual hexadecimal value**.
3. Converts the hexadecimal number into its **equivalent decimal (BCD) representation**.
4. Displays the result.

---

# 4. System Requirements

* **Architecture:** x86-64
* **Assembler:** NASM (Netwide Assembler)
* **Operating System:** Linux / Ubuntu
* **Linker:** `ld`

---

# 5. Tools Used

* NASM Assembler
* Linux Terminal
* GNU Linker (`ld`)

---

# 6. Algorithm

### Step 1: Display Prompt

Display the message **"Enter 4-digit Hex Number:"** to the user.

### Step 2: Accept Input

Read the **4-digit hexadecimal number** from the keyboard.

### Step 3: Convert ASCII to Hex

1. Initialize register **RBX = 0**.
2. For each of the 4 digits:

   * Rotate RBX left by **4 bits**.
   * Convert ASCII digit to numeric value.
   * Add the numeric value to RBX.

### Step 4: Convert Hex to BCD

1. Move the hexadecimal value into **RAX**.
2. Repeatedly divide the value by **10**.
3. Store each **remainder** (decimal digit).
4. Push remainders on stack.

### Step 5: Display BCD Result

1. Pop digits from stack.
2. Convert digits to **ASCII**.
3. Store them in BCD buffer.
4. Print the resulting BCD number.

### Step 6: Exit Program

Terminate the program using **exit system call**.

---

# 7. System Calls Used

| Syscall | Number | Purpose           |
| ------- | ------ | ----------------- |
| read    | 0      | Accept input      |
| write   | 1      | Display output    |
| exit    | 60     | Terminate program |

Macro `scall` is used to simplify system calls.

---

# 8. Data Structures

### Data Section

Stores:

* Prompt message
* Result message
* Newline character

### BSS Section

Stores:

* `num` → input hex number buffer
* `bcd` → buffer to store converted BCD digits

---

# 9. Program Flow

```
Start
  ↓
Display input message
  ↓
Accept 4-digit hex number
  ↓
Convert ASCII hex → Hex value
  ↓
Convert Hex → Decimal (BCD) using division
  ↓
Store digits
  ↓
Display result
  ↓
Exit
```

---

# 10. Example

### Input

```
Enter 4-digit Hex Number: 1A2F
```

### Conversion

```
Hex: 1A2F
Decimal: 6703
```

### Output

```
Equivalent BCD Number: 6703
```

---

# 11. Compilation and Execution

### Step 1: Assemble

```bash
nasm -f elf64 hex_to_bcd.asm
```

### Step 2: Link

```bash
ld -o hex_to_bcd hex_to_bcd.o
```

### Step 3: Run

```bash
./hex_to_bcd
```

---

# 12. Conclusion

The program successfully demonstrates:

* **ASCII to Hex conversion**
* **Hex to BCD conversion using repeated division**
* Use of **system calls in x86-64 assembly**

This program helps in understanding **number system conversion and low-level programming concepts** in Assembly Language.
