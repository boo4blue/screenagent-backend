.class Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
.super Ljava/lang/Object;
.source "AgentRunner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentRunner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExecutionOutcome"
.end annotation


# instance fields
.field final detail:Ljava/lang/String;

.field final error:Ljava/lang/String;

.field final ok:Z

.field final summary:Ljava/lang/String;


# direct methods
.method private constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 386
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 387
    iput-boolean p1, p0, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->ok:Z

    .line 388
    iput-object p2, p0, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->summary:Ljava/lang/String;

    .line 389
    iput-object p3, p0, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->detail:Ljava/lang/String;

    .line 390
    iput-object p4, p0, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;->error:Ljava/lang/String;

    .line 391
    return-void
.end method

.method static fail(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    .locals 3

    .line 398
    new-instance v0, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    const/4 v1, 0x0

    const-string v2, ""

    invoke-direct {v0, v1, p1, v2, p0}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static ok(Ljava/lang/String;Ljava/lang/String;)Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;
    .locals 3

    .line 394
    new-instance v0, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;

    const/4 v1, 0x1

    const-string v2, ""

    invoke-direct {v0, v1, p0, p1, v2}, Lcom/freebuff/screenagent/AgentRunner$ExecutionOutcome;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
