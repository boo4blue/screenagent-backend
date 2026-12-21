.class Lcom/freebuff/screenagent/ScreenCaptureManager$1;
.super Landroid/media/projection/MediaProjection$Callback;
.source "ScreenCaptureManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/ScreenCaptureManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/freebuff/screenagent/ScreenCaptureManager;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/ScreenCaptureManager;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$1;->this$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-direct {p0}, Landroid/media/projection/MediaProjection$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onStop()V
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$1;->this$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/freebuff/screenagent/ScreenCaptureManager;->access$000(Lcom/freebuff/screenagent/ScreenCaptureManager;Z)V

    .line 65
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$1;->this$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-static {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->access$100(Lcom/freebuff/screenagent/ScreenCaptureManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$1;->this$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-static {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->access$200(Lcom/freebuff/screenagent/ScreenCaptureManager;)Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$1;->this$0:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-static {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->access$200(Lcom/freebuff/screenagent/ScreenCaptureManager;)Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;

    move-result-object v0

    invoke-interface {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;->onStopped()V

    .line 68
    :cond_0
    return-void
.end method
