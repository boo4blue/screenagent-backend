.class Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;
.super Ljava/lang/Object;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HitCandidate"
.end annotation


# instance fields
.field final area:J

.field final bounds:Landroid/graphics/Rect;

.field final className:Ljava/lang/String;

.field final depth:I

.field final desc:Ljava/lang/String;

.field final node:Landroid/view/accessibility/AccessibilityNodeInfo;

.field final sensitive:Z

.field final text:Ljava/lang/String;

.field final viewId:Ljava/lang/String;

.field final window:Landroid/view/accessibility/AccessibilityWindowInfo;


# direct methods
.method constructor <init>(JILandroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityWindowInfo;Landroid/graphics/Rect;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    iput-wide p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->area:J

    .line 167
    iput p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->depth:I

    .line 168
    iput-object p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 169
    iput-object p5, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->window:Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 170
    iput-object p6, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->bounds:Landroid/graphics/Rect;

    .line 171
    iput-boolean p7, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->sensitive:Z

    .line 172
    iput-object p8, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->text:Ljava/lang/String;

    .line 173
    iput-object p9, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->desc:Ljava/lang/String;

    .line 174
    iput-object p10, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->viewId:Ljava/lang/String;

    .line 175
    iput-object p11, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->className:Ljava/lang/String;

    .line 176
    return-void
.end method
