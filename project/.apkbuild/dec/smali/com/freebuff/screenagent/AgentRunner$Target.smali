.class Lcom/freebuff/screenagent/AgentRunner$Target;
.super Ljava/lang/Object;
.source "AgentRunner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Target"
.end annotation


# instance fields
.field error:Ljava/lang/String;

.field label:Ljava/lang/String;

.field ok:Z

.field x:F

.field y:F


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 406
    const-string v0, ""

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->label:Ljava/lang/String;

    .line 407
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentRunner$Target;->error:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/freebuff/screenagent/AgentRunner$1;)V
    .locals 0

    .line 402
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentRunner$Target;-><init>()V

    return-void
.end method
