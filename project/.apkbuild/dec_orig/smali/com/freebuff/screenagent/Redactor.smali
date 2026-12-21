.class public final Lcom/freebuff/screenagent/Redactor;
.super Ljava/lang/Object;
.source "Redactor.java"


# static fields
.field private static final AWS_KEY:Ljava/util/regex/Pattern;

.field private static final BEARER:Ljava/util/regex/Pattern;

.field private static final CARD_CANDIDATE:Ljava/util/regex/Pattern;

.field private static final GITHUB_KEY:Ljava/util/regex/Pattern;

.field private static final GOOGLE_KEY:Ljava/util/regex/Pattern;

.field private static final JWT:Ljava/util/regex/Pattern;

.field private static final KEY_VALUE:Ljava/util/regex/Pattern;

.field private static final OPENAI_KEY:Ljava/util/regex/Pattern;

.field private static final SENSITIVE_LABEL:Ljava/util/regex/Pattern;

.field private static final SLACK_KEY:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const-string v0, "(?i)\\b(Bearer\\s+)[A-Za-z0-9._~+/\\-]{8,}=*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->BEARER:Ljava/util/regex/Pattern;

    .line 9
    const-string v0, "\\bsk-(?:ant-|proj-)?[A-Za-z0-9_\\-]{12,}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->OPENAI_KEY:Ljava/util/regex/Pattern;

    .line 10
    const-string v0, "\\bAIza[0-9A-Za-z_\\-]{20,}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->GOOGLE_KEY:Ljava/util/regex/Pattern;

    .line 11
    const-string v0, "\\bgh[pousr]_[A-Za-z0-9]{20,}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->GITHUB_KEY:Ljava/util/regex/Pattern;

    .line 12
    const-string v0, "\\bxox[baprs]-[A-Za-z0-9\\-]{10,}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->SLACK_KEY:Ljava/util/regex/Pattern;

    .line 13
    const-string v0, "\\bAKIA[0-9A-Z]{16}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->AWS_KEY:Ljava/util/regex/Pattern;

    .line 14
    const-string v0, "\\beyJ[A-Za-z0-9_\\-]{8,}\\.[A-Za-z0-9_\\-]{8,}\\.[A-Za-z0-9_\\-]{8,}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->JWT:Ljava/util/regex/Pattern;

    .line 15
    const-string v0, "(?i)\\b(password|passwd|passcode|pwd|pin|otp|cvv|cvc|api[_-]?key|secret|token)\\b(\\s*[:=]\\s*)(\"[^\"]*\"|\'[^\']*\'|[^\\s,;]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->KEY_VALUE:Ljava/util/regex/Pattern;

    .line 17
    const-string v0, "(?<!\\d)(?:\\d[ -]?){13,19}(?!\\d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->CARD_CANDIDATE:Ljava/util/regex/Pattern;

    .line 18
    const-string v0, "(?i)(password|passwd|passcode|pass[\\s_-]?code|one[\\s_-]?time|\\botp\\b|\\bpincode\\b|\\bpin\\b|cvv|cvc|card[\\s_-]?number|credit[\\s_-]?card|secret|api[_-]?key|access[_-]?token|auth[_-]?token)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Redactor;->SENSITIVE_LABEL:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clean(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 78
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    invoke-static {p0}, Lcom/freebuff/screenagent/Redactor;->redact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_1

    return-object p0

    .line 80
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p1, p1, -0x1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isSensitiveLabel(Ljava/lang/String;)Z
    .locals 1

    .line 24
    if-eqz p0, :cond_0

    sget-object v0, Lcom/freebuff/screenagent/Redactor;->SENSITIVE_LABEL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static luhnValid(Ljava/lang/String;)Z
    .locals 7

    .line 63
    nop

    .line 64
    nop

    .line 65
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ltz v0, :cond_1

    .line 66
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int/lit8 v5, v5, -0x30

    .line 67
    if-eqz v4, :cond_0

    .line 68
    mul-int/lit8 v5, v5, 0x2

    .line 69
    const/16 v6, 0x9

    if-le v5, v6, :cond_0

    add-int/lit8 v5, v5, -0x9

    .line 71
    :cond_0
    add-int/2addr v3, v5

    .line 72
    nop

    .line 65
    xor-int/lit8 v4, v4, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 74
    :cond_1
    rem-int/lit8 v3, v3, 0xa

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method public static redact(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 28
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 29
    :cond_0
    nop

    .line 30
    sget-object v0, Lcom/freebuff/screenagent/Redactor;->BEARER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1[REDACTED]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 31
    sget-object v0, Lcom/freebuff/screenagent/Redactor;->OPENAI_KEY:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "[REDACTED]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 32
    sget-object v1, Lcom/freebuff/screenagent/Redactor;->GOOGLE_KEY:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 33
    sget-object v1, Lcom/freebuff/screenagent/Redactor;->GITHUB_KEY:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 34
    sget-object v1, Lcom/freebuff/screenagent/Redactor;->SLACK_KEY:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 35
    sget-object v1, Lcom/freebuff/screenagent/Redactor;->AWS_KEY:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 36
    sget-object v1, Lcom/freebuff/screenagent/Redactor;->JWT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 37
    sget-object v0, Lcom/freebuff/screenagent/Redactor;->KEY_VALUE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1$2[REDACTED]"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 38
    invoke-static {p0}, Lcom/freebuff/screenagent/Redactor;->redactCards(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 39
    return-object p0
.end method

.method private static redactCards(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 43
    sget-object v0, Lcom/freebuff/screenagent/Redactor;->CARD_CANDIDATE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 44
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 45
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 46
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    .line 47
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 49
    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 50
    const/16 v5, 0x30

    if-lt v4, v5, :cond_0

    const/16 v5, 0x39

    if-gt v4, v5, :cond_0

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 48
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 52
    :cond_1
    nop

    .line 53
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0xd

    if-lt v3, v4, :cond_2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x13

    if-gt v3, v4, :cond_2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/freebuff/screenagent/Redactor;->luhnValid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 54
    const-string v1, "[REDACTED]"

    .line 56
    :cond_2
    invoke-static {v1}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuffer;Ljava/lang/String;)Ljava/util/regex/Matcher;

    .line 57
    goto :goto_0

    .line 58
    :cond_3
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuffer;)Ljava/lang/StringBuffer;

    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
