.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field public final synthetic f$1:Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$1:Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;

    iput-object p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$5:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final visit(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$1:Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;

    iget-object v2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;->f$5:Ljava/util/List;

    move-object v6, p1

    move v7, p2

    move-object v8, p3

    invoke-virtual/range {v0 .. v8}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$findTargetInternal$4$com-freebuff-screenagent-AgentAccessibilityService(Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V

    return-void
.end method
