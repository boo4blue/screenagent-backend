.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda4;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda4;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$foregroundPackage$8$com-freebuff-screenagent-AgentAccessibilityService()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
