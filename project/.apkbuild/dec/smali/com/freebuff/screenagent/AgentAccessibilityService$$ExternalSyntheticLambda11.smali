.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;->f$1:I

    iput p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iget v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;->f$1:I

    iget v2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$nodeAt$5$com-freebuff-screenagent-AgentAccessibilityService(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object v0

    return-object v0
.end method
