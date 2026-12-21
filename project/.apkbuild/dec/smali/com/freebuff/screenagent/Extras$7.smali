.class Lcom/freebuff/screenagent/Extras$7;
.super Ljava/lang/Object;
.source "Extras.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/Extras;->dispatch(Landroid/accessibilityservice/AccessibilityService;Landroid/os/Handler;Landroid/accessibilityservice/GestureDescription;J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$gesture:Landroid/accessibilityservice/GestureDescription;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$service:Landroid/accessibilityservice/AccessibilityService;


# direct methods
.method constructor <init>(Landroid/accessibilityservice/AccessibilityService;Landroid/accessibilityservice/GestureDescription;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/CountDownLatch;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 215
    iput-object p1, p0, Lcom/freebuff/screenagent/Extras$7;->val$service:Landroid/accessibilityservice/AccessibilityService;

    iput-object p2, p0, Lcom/freebuff/screenagent/Extras$7;->val$gesture:Landroid/accessibilityservice/GestureDescription;

    iput-object p3, p0, Lcom/freebuff/screenagent/Extras$7;->val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p4, p0, Lcom/freebuff/screenagent/Extras$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    iput-object p5, p0, Lcom/freebuff/screenagent/Extras$7;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 217
    iget-object v0, p0, Lcom/freebuff/screenagent/Extras$7;->val$service:Landroid/accessibilityservice/AccessibilityService;

    iget-object v1, p0, Lcom/freebuff/screenagent/Extras$7;->val$gesture:Landroid/accessibilityservice/GestureDescription;

    new-instance v2, Lcom/freebuff/screenagent/Extras$7$1;

    invoke-direct {v2, p0}, Lcom/freebuff/screenagent/Extras$7$1;-><init>(Lcom/freebuff/screenagent/Extras$7;)V

    iget-object v3, p0, Lcom/freebuff/screenagent/Extras$7;->val$handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2, v3}, Landroid/accessibilityservice/AccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result v0

    .line 226
    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/Extras$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 227
    :cond_0
    return-void
.end method
