.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$pressKey$11$com-freebuff-screenagent-AgentAccessibilityService(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v0

    return-object v0
.end method
