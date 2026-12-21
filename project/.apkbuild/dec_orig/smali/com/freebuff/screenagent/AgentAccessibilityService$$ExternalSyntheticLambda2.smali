.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final visit(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$sensitiveBoundsInternal$7$com-freebuff-screenagent-AgentAccessibilityService(Ljava/util/List;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V

    return-void
.end method
