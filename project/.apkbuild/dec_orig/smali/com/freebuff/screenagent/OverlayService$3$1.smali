.class Lcom/freebuff/screenagent/OverlayService$3$1;
.super Ljava/lang/Object;
.source "OverlayService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/OverlayService$3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/freebuff/screenagent/OverlayService$3;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/OverlayService$3;)V
    .locals 0

    .line 497
    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 500
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    iget-boolean v0, v0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    iget-boolean v0, v0, Lcom/freebuff/screenagent/OverlayService$3;->longFired:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    iget-object v0, v0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$700(Lcom/freebuff/screenagent/OverlayService;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 501
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/freebuff/screenagent/OverlayService$3;->longFired:Z

    .line 502
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    iget-object v0, v0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$800(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/FloatingButtonView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    iget-object v0, v0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$800(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/FloatingButtonView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->performHapticFeedback(I)Z

    .line 503
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3$1;->this$1:Lcom/freebuff/screenagent/OverlayService$3;

    iget-object v0, v0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$900(Lcom/freebuff/screenagent/OverlayService;)V

    .line 504
    return-void

    .line 500
    :cond_2
    :goto_0
    return-void
.end method
