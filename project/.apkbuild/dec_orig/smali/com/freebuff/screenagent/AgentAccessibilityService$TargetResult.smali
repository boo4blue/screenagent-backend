.class public Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TargetResult"
.end annotation


# instance fields
.field public bounds:Landroid/graphics/Rect;

.field public error:Ljava/lang/String;

.field public label:Ljava/lang/String;

.field public ok:Z

.field public sensitive:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    const-string v0, ""

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->label:Ljava/lang/String;

    .line 90
    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->error:Ljava/lang/String;

    return-void
.end method

.method public static fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;
    .locals 2

    .line 93
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;-><init>()V

    .line 94
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->ok:Z

    .line 95
    iput-object p0, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->error:Ljava/lang/String;

    .line 96
    return-object v0
.end method
