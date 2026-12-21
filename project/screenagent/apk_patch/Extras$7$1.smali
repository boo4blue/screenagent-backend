.class Lcom/freebuff/screenagent/Extras$7$1;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "Extras.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/Extras$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/freebuff/screenagent/Extras$7;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/Extras$7;)V
    .locals 0

    .prologue
    .line 217
    iput-object p1, p0, Lcom/freebuff/screenagent/Extras$7$1;->this$0:Lcom/freebuff/screenagent/Extras$7;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .prologue
    .line 223
    iget-object v0, p0, Lcom/freebuff/screenagent/Extras$7$1;->this$0:Lcom/freebuff/screenagent/Extras$7;

    iget-object v0, v0, Lcom/freebuff/screenagent/Extras$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 224
    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 2

    .prologue
    .line 219
    iget-object v0, p0, Lcom/freebuff/screenagent/Extras$7$1;->this$0:Lcom/freebuff/screenagent/Extras$7;

    iget-object v0, v0, Lcom/freebuff/screenagent/Extras$7;->val$ok:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 220
    iget-object v0, p0, Lcom/freebuff/screenagent/Extras$7$1;->this$0:Lcom/freebuff/screenagent/Extras$7;

    iget-object v0, v0, Lcom/freebuff/screenagent/Extras$7;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 221
    return-void
.end method
