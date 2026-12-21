.class public final Lcom/freebuff/screenagent/Risk;
.super Ljava/lang/Object;
.source "Risk.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/Risk$Assessment;
    }
.end annotation


# static fields
.field private static final ACCOUNT:Ljava/util/regex/Pattern;

.field private static final DELETION:Ljava/util/regex/Pattern;

.field private static final FORM:Ljava/util/regex/Pattern;

.field private static final PAYMENT:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 17
    const-string v0, "\\b(pay|payment|pay now|buy|buy now|purchase|checkout|place\\s+order|order\\s+now|complete\\s+purchase|subscribe|donate|transfer\\s+money|send\\s+money|withdraw|add\\s+payment|billing)\\b"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Risk;->PAYMENT:Ljava/util/regex/Pattern;

    .line 20
    const-string v0, "\\b(delete|remove|erase|wipe|uninstall|factory\\s+reset|clear\\s+all|discard|trash)\\b"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Risk;->DELETION:Ljava/util/regex/Pattern;

    .line 23
    const-string v0, "\\b(change\\s+password|reset\\s+password|forgot\\s+password|delete\\s+account|deactivate|close\\s+account|log\\s+out|logout|sign\\s+out|change\\s+email|change\\s+phone|two[\\s-]?factor|2fa|linked\\s+account|revoke\\s+access|remove\\s+device)\\b"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Risk;->ACCOUNT:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "\\b(submit|apply\\s+now|confirm\\s+order|register|sign\\s+up|create\\s+account|book\\s+now|reserve|complete\\s+form)\\b"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/freebuff/screenagent/Risk;->FORM:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/List;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 69
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_0
    return-void
.end method

.method public static assess(Lorg/json/JSONObject;Ljava/lang/String;)Lcom/freebuff/screenagent/Risk$Assessment;
    .locals 5

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 44
    const/4 v1, 0x0

    if-nez p0, :cond_0

    new-instance p0, Lcom/freebuff/screenagent/Risk$Assessment;

    invoke-direct {p0, v1, v0}, Lcom/freebuff/screenagent/Risk$Assessment;-><init>(ZLjava/util/List;)V

    return-object p0

    .line 46
    :cond_0
    const-string v2, "risk"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "high"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 47
    const-string v2, "The model marked this action as high risk."

    invoke-static {v0, v2}, Lcom/freebuff/screenagent/Risk;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 50
    :cond_1
    invoke-static {p0}, Lcom/freebuff/screenagent/Actions;->isClickLike(Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 51
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "target"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p1, :cond_2

    move-object p1, v3

    :cond_2
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 53
    sget-object v2, Lcom/freebuff/screenagent/Risk;->PAYMENT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "This looks like a payment, purchase, or money transfer."

    invoke-static {v0, v2}, Lcom/freebuff/screenagent/Risk;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 54
    :cond_3
    sget-object v2, Lcom/freebuff/screenagent/Risk;->DELETION:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "This looks like a deletion or removal."

    invoke-static {v0, v2}, Lcom/freebuff/screenagent/Risk;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 55
    :cond_4
    sget-object v2, Lcom/freebuff/screenagent/Risk;->ACCOUNT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "This looks like an account or security change."

    invoke-static {v0, v2}, Lcom/freebuff/screenagent/Risk;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 56
    :cond_5
    sget-object v2, Lcom/freebuff/screenagent/Risk;->FORM:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "This looks like a form submission."

    invoke-static {v0, p1}, Lcom/freebuff/screenagent/Risk;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 60
    :cond_6
    const-string p1, "action"

    invoke-virtual {p0, p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 61
    const-string v2, "typeText"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "submit"

    invoke-virtual {p0, p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 62
    const-string p0, "This action submits or confirms a form."

    invoke-static {v0, p0}, Lcom/freebuff/screenagent/Risk;->add(Ljava/util/List;Ljava/lang/String;)V

    .line 65
    :cond_7
    new-instance p0, Lcom/freebuff/screenagent/Risk$Assessment;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1, v0}, Lcom/freebuff/screenagent/Risk$Assessment;-><init>(ZLjava/util/List;)V

    return-object p0
.end method
