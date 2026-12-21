.class public Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ActionResult"
.end annotation


# instance fields
.field public detail:Ljava/lang/String;

.field public error:Ljava/lang/String;

.field public ok:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    const-string v0, ""

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->error:Ljava/lang/String;

    .line 103
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->detail:Ljava/lang/String;

    return-void
.end method

.method public static fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 2

    .line 113
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;-><init>()V

    .line 114
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok:Z

    .line 115
    iput-object p0, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->error:Ljava/lang/String;

    .line 116
    return-object v0
.end method

.method public static ok(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 2

    .line 106
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;-><init>()V

    .line 107
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok:Z

    .line 108
    iput-object p0, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->detail:Ljava/lang/String;

    .line 109
    return-object v0
.end method
