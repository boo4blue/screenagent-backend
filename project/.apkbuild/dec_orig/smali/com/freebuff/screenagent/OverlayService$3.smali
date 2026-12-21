.class Lcom/freebuff/screenagent/OverlayService$3;
.super Ljava/lang/Object;
.source "OverlayService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/OverlayService;->setupFloatingButton()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downRawX:F

.field downRawY:F

.field dragging:Z

.field final holdRunnable:Ljava/lang/Runnable;

.field longFired:Z

.field startX:I

.field startY:I

.field final synthetic this$0:Lcom/freebuff/screenagent/OverlayService;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 497
    new-instance p1, Lcom/freebuff/screenagent/OverlayService$3$1;

    invoke-direct {p1, p0}, Lcom/freebuff/screenagent/OverlayService$3$1;-><init>(Lcom/freebuff/screenagent/OverlayService$3;)V

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->holdRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 509
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    .line 552
    return v2

    .line 544
    :pswitch_0
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1100(Lcom/freebuff/screenagent/OverlayService;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 545
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    if-eqz p1, :cond_0

    .line 546
    iput-boolean v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    .line 547
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1500(Lcom/freebuff/screenagent/OverlayService;)V

    .line 548
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    iget-object p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p2}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {p1, p2, v0}, Lcom/freebuff/screenagent/Settings;->setFabPosition(Landroid/content/Context;II)V

    .line 550
    :cond_0
    return v1

    .line 520
    :pswitch_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->downRawX:F

    sub-float/2addr p1, v0

    .line 521
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->downRawY:F

    sub-float/2addr p2, v0

    .line 522
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->longFired:Z

    if-nez v0, :cond_1

    float-to-double v2, p1

    float-to-double v4, p2

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v0

    float-to-double v4, v0

    cmpl-double v0, v2, v4

    if-lez v0, :cond_1

    .line 523
    iput-boolean v1, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    .line 524
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$1100(Lcom/freebuff/screenagent/OverlayService;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 526
    :cond_1
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    if-eqz v0, :cond_2

    .line 527
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    iget v3, p0, Lcom/freebuff/screenagent/OverlayService$3;->startX:I

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Lcom/freebuff/screenagent/OverlayService;->access$1200(Lcom/freebuff/screenagent/OverlayService;I)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 528
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->startY:I

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v2, p2

    invoke-static {v0, v2}, Lcom/freebuff/screenagent/OverlayService;->access$1300(Lcom/freebuff/screenagent/OverlayService;I)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 529
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1400(Lcom/freebuff/screenagent/OverlayService;)V

    .line 531
    :cond_2
    return v1

    .line 534
    :pswitch_2
    iget-object p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p2}, Lcom/freebuff/screenagent/OverlayService;->access$1100(Lcom/freebuff/screenagent/OverlayService;)Landroid/os/Handler;

    move-result-object p2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->holdRunnable:Ljava/lang/Runnable;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 535
    iget-boolean p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    if-eqz p2, :cond_3

    .line 536
    iput-boolean v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    .line 537
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1500(Lcom/freebuff/screenagent/OverlayService;)V

    .line 538
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    iget-object p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p2}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {p1, p2, v0}, Lcom/freebuff/screenagent/Settings;->setFabPosition(Landroid/content/Context;II)V

    goto :goto_0

    .line 539
    :cond_3
    iget-boolean p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->longFired:Z

    if-nez p2, :cond_4

    .line 540
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    .line 542
    :cond_4
    :goto_0
    return v1

    .line 511
    :pswitch_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->downRawX:F

    .line 512
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->downRawY:F

    .line 513
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->startX:I

    .line 514
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->startY:I

    .line 515
    iput-boolean v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->dragging:Z

    .line 516
    iput-boolean v2, p0, Lcom/freebuff/screenagent/OverlayService$3;->longFired:Z

    .line 517
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService$3;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->access$1100(Lcom/freebuff/screenagent/OverlayService;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/freebuff/screenagent/OverlayService$3;->holdRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {p1, p2, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 518
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
