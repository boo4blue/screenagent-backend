.class Lcom/freebuff/screenagent/OverlayService$2;
.super Ljava/lang/Object;
.source "OverlayService.java"

# interfaces
.implements Lcom/freebuff/screenagent/SelectionView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/OverlayService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/freebuff/screenagent/OverlayService;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$2;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$2;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$600(Lcom/freebuff/screenagent/OverlayService;)V

    .line 220
    return-void
.end method

.method public onElementSelected(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V
    .locals 1

    .line 209
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$2;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0, p1}, Lcom/freebuff/screenagent/OverlayService;->access$400(Lcom/freebuff/screenagent/OverlayService;Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V

    .line 210
    return-void
.end method

.method public onRegionSelected(Landroid/graphics/Rect;)V
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$2;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0, p1}, Lcom/freebuff/screenagent/OverlayService;->access$500(Lcom/freebuff/screenagent/OverlayService;Landroid/graphics/Rect;)V

    .line 215
    return-void
.end method

.method public probeAt(FF)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;
    .locals 1

    .line 203
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v0

    .line 204
    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->nodeAt(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object p1

    :goto_0
    return-object p1
.end method
