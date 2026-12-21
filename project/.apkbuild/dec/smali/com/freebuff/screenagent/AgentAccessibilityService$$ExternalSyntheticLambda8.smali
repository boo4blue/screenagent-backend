.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

.field public final synthetic f$3:Ljava/util/Set;

.field public final synthetic f$4:Ljava/lang/StringBuilder;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;[ILcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;Ljava/util/Set;Ljava/lang/StringBuilder;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$1:[I

    iput-object p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$2:Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    iput-object p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$3:Ljava/util/Set;

    iput-object p5, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$4:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public final visit(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$1:[I

    iget-object v2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$2:Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$3:Ljava/util/Set;

    iget-object v4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;->f$4:Ljava/lang/StringBuilder;

    move-object v5, p1

    move v6, p2

    move-object v7, p3

    invoke-virtual/range {v0 .. v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$observeInternal$2$com-freebuff-screenagent-AgentAccessibilityService([ILcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;Ljava/util/Set;Ljava/lang/StringBuilder;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V

    return-void
.end method
