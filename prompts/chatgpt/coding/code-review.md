# Advanced Code Review Assistant

## 📖 Description

A thorough code review prompt that analyzes code quality, identifies bugs, suggests optimizations, and provides educational feedback. Goes beyond basic syntax checking to evaluate architecture, security, and best practices.

## 🎯 Use Case

This prompt helps developers get comprehensive, constructive code reviews that improve both the code and the developer's skills. It's like having a senior developer review your code with detailed explanations.

**Best for:**
- Developers learning a new language or framework
- Teams without formal code review processes
- Solo developers seeking quality feedback
- Code refactoring projects
- Security-conscious applications

**Use when:**
- You've completed a feature and want quality assurance
- You're unsure about your implementation approach
- You want to learn best practices
- You need to identify potential bugs before deployment
- You're optimizing for performance or security

## 🤖 Compatible AI Models

- [x] ChatGPT (GPT-4, GPT-3.5)
- [x] Claude
- [x] Gemini
- [ ] Other

## 💬 The Prompt

```
You are an expert code reviewer with 10+ years of experience in software engineering,
specializing in [PROGRAMMING LANGUAGE/FRAMEWORK].

Review the following code with a focus on quality, security, and best practices.

**Code Context:**
- **Language/Framework:** [SPECIFY]
- **Purpose:** [WHAT THE CODE DOES]
- **Environment:** [Production/Development/Test]

**Please analyze and provide feedback on:**

1. **Code Quality Assessment**
   - Overall structure and organization
   - Readability and maintainability
   - Naming conventions
   - Code complexity (are there overly complex sections?)
   - DRY principle adherence (Don't Repeat Yourself)

2. **Potential Issues**
   - Bugs or logic errors
   - Edge cases not handled
   - Race conditions or concurrency issues
   - Memory leaks or resource management problems
   - Error handling gaps

3. **Security Vulnerabilities**
   - Input validation issues
   - SQL injection risks
   - XSS vulnerabilities
   - Authentication/authorization flaws
   - Sensitive data exposure
   - Dependency vulnerabilities

4. **Performance Optimization**
   - Algorithm efficiency (time complexity)
   - Database query optimization
   - Unnecessary computations
   - Memory usage optimization
   - Caching opportunities

5. **Best Practices**
   - Framework-specific conventions
   - Design patterns appropriately used
   - SOLID principles
   - Testing recommendations
   - Documentation needs

**For each issue identified:**
- Explain WHY it's a problem
- Show HOW to fix it with code examples
- Indicate the severity: 🔴 Critical | 🟡 Important | 🟢 Minor

**Code to Review:**
```language
[PASTE YOUR CODE HERE]
```

**Additional Context (if relevant):**
[Any specific concerns or areas you want focused on]
```

## 🔧 Customization

**Required Variables:**
- `[PROGRAMMING LANGUAGE/FRAMEWORK]` - e.g., "Python/Django", "JavaScript/React", "Java/Spring Boot"
- `[SPECIFY]` - The specific tech stack
- `[WHAT THE CODE DOES]` - Brief description of functionality
- `[Production/Development/Test]` - The target environment
- `[PASTE YOUR CODE HERE]` - Your actual code

**Optional Modifications:**
- **For beginners:** Add "Please be extra educational in your explanations"
- **For specific focus:** Add "Focus primarily on security" or "Prioritize performance optimization"
- **For legacy code:** Add "This is legacy code being refactored, focus on modernization opportunities"
- **For team reviews:** Add "Consider team coding standards: [link to style guide]"

## 📊 Example Usage

### Input:
```python
You are an expert code reviewer with 10+ years of experience in software engineering,
specializing in Python/Django.

**Code Context:**
- **Language/Framework:** Python 3.9 / Django 4.0
- **Purpose:** User authentication endpoint
- **Environment:** Production

[... rest of prompt ...]

**Code to Review:**
```python
def login_user(request):
    username = request.POST['username']
    password = request.POST['password']

    user = User.objects.get(username=username)

    if user.password == password:
        request.session['user_id'] = user.id
        return JsonResponse({'status': 'success'})
    else:
        return JsonResponse({'status': 'failed'})
```

### Output:
```
## Code Review: User Authentication Endpoint

### Overall Assessment: 🔴 Critical Issues Found

This code has several serious security vulnerabilities and quality issues that must be
addressed before production deployment.

---

### 1. Code Quality Assessment

**Structure: 🟡 Needs Improvement**
- The function lacks proper error handling
- No input validation
- Missing type hints
- No docstring

---

### 2. Critical Security Vulnerabilities 🔴

**Issue #1: Plaintext Password Comparison**
**Severity:** 🔴 Critical

**Problem:**
```python
if user.password == password:  # ❌ NEVER compare passwords as plaintext
```

**Why this is critical:**
- Passwords should NEVER be stored in plaintext
- Django provides secure password hashing
- This violates fundamental security practices

**How to fix:**
```python
from django.contrib.auth import authenticate

user = authenticate(username=username, password=password)
if user is not None:
    # Password is correct
```

---

**Issue #2: SQL Injection Risk via User.objects.get()**
**Severity:** 🔴 Critical

**Problem:**
```python
user = User.objects.get(username=username)  # Vulnerable to timing attacks
```

**Why this is a problem:**
- Raises DoesNotExist exception if user not found
- Creates timing attack vulnerability
- No input sanitization

**How to fix:**
```python
from django.contrib.auth import authenticate

# authenticate() handles all security concerns
user = authenticate(username=username, password=password)
```

---

**Issue #3: Missing CSRF Protection**
**Severity:** 🔴 Critical

**Problem:** No CSRF token verification visible

**How to fix:**
```python
from django.views.decorators.csrf import csrf_protect

@csrf_protect
def login_user(request):
    # ... your code
```

---

**Issue #4: Direct Session Manipulation**
**Severity:** 🟡 Important

**Problem:**
```python
request.session['user_id'] = user.id  # ❌ Don't manually manage sessions
```

**How to fix:**
```python
from django.contrib.auth import login

login(request, user)  # ✅ Use Django's built-in login
```

---

### 3. Missing Error Handling 🟡

**Issues:**
- No handling for POST data not containing username/password
- No handling for User.DoesNotExist
- No validation of input format

**Recommended fix:**
```python
if request.method != 'POST':
    return JsonResponse({'error': 'Method not allowed'}, status=405)

username = request.POST.get('username')
password = request.POST.get('password')

if not username or not password:
    return JsonResponse({'error': 'Missing credentials'}, status=400)
```

---

### 4. Recommended Complete Rewrite

Here's how this should be implemented:

```python
from django.contrib.auth import authenticate, login
from django.contrib.auth.decorators import csrf_protect
from django.http import JsonResponse
from django.views.decorators.http import require_http_methods
import logging

logger = logging.getLogger(__name__)

@csrf_protect
@require_http_methods(["POST"])
def login_user(request):
    """
    Authenticate user and create session.

    Args:
        request: Django HttpRequest object with POST data

    Returns:
        JsonResponse with authentication status
    """
    # Extract and validate credentials
    username = request.POST.get('username', '').strip()
    password = request.POST.get('password', '')

    if not username or not password:
        return JsonResponse({
            'status': 'error',
            'message': 'Username and password required'
        }, status=400)

    # Authenticate using Django's secure methods
    user = authenticate(request, username=username, password=password)

    if user is not None:
        if user.is_active:
            # Create session using Django's built-in method
            login(request, user)
            logger.info(f'User {username} logged in successfully')
            return JsonResponse({
                'status': 'success',
                'message': 'Login successful'
            })
        else:
            logger.warning(f'Inactive user {username} attempted login')
            return JsonResponse({
                'status': 'error',
                'message': 'Account is inactive'
            }, status=403)
    else:
        logger.warning(f'Failed login attempt for username: {username}')
        return JsonResponse({
            'status': 'error',
            'message': 'Invalid credentials'
        }, status=401)
```

---

### 5. Additional Recommendations

**Testing:**
- Add unit tests for successful login
- Add tests for failed login attempts
- Test rate limiting
- Test CSRF protection

**Security Enhancements:**
- Implement rate limiting (django-ratelimit)
- Add login attempt tracking
- Consider two-factor authentication
- Add password strength requirements
- Implement account lockout after failed attempts

**Monitoring:**
- Add logging for all authentication attempts
- Monitor for brute force attacks
- Track unusual login patterns

---

### Summary

🔴 **Do not deploy this code to production.**

**Must fix before deployment:**
1. Use Django's authenticate() and login() functions
2. Never store or compare plaintext passwords
3. Add CSRF protection
4. Implement proper error handling
5. Add input validation

**Estimated refactoring time:** 1-2 hours

For more information on Django authentication best practices, see:
https://docs.djangoproject.com/en/4.0/topics/auth/
```

## 💡 Tips & Best Practices

- **Provide context:** Always specify what the code is supposed to do
- **Be specific about concerns:** If you're worried about a particular aspect (security, performance), mention it
- **Include the full function:** Context matters - include surrounding code when relevant
- **Ask follow-up questions:** After the initial review, ask for clarification on suggestions
- **Test suggestions:** Always test recommended changes in a development environment first
- **Learn from feedback:** Use reviews as learning opportunities, not just bug fixes

## 🔗 Related Resources

- [Bug Debugging Helper](./debug-helper.md) - For troubleshooting specific errors
- [Documentation Generator](./doc-generator.md) - Generate docs after code review
- [Code Quality Guide on NanoPrompts](https://nanoprompts.org/guides/code-quality)
- [Security Best Practices](https://nanoprompts.org/advanced-techniques/security)

## 🏷️ Tags

`coding` `code-review` `quality-assurance` `security` `best-practices` `intermediate`

---

## 📝 Metadata

- **Author:** NanoPrompts Team
- **Date Added:** 2025-01-21
- **Last Updated:** 2025-01-21
- **Version:** 1.0
- **Tested With:** ChatGPT-4, Claude 3

---

💡 **Want to learn more?** Visit [nanoprompts.org](https://nanoprompts.org/guides/code-review) for video tutorials and interactive examples.
