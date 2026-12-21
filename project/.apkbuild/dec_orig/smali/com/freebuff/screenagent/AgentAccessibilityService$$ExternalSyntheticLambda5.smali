.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;IILjava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$1:I

    iput p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$2:I

    iput-object p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final visit(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iget v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$1:I

    iget v2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$2:I

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;->f$3:Ljava/util/List;

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-virtual/range {v0 .. v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$nodeAtInternal$6$com-freebuff-screenagent-AgentAccessibilityService(IILjava/util/List;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V

    return-void
.end method
