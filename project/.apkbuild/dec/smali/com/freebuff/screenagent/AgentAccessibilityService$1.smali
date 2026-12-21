.class Lcom/freebuff/screenagent/AgentAccessibilityService$1;
.super Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/AgentAccessibilityService;->dispatchAndWait(Landroid/accessibilityservice/GestureDescription;J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

.field final synthetic val$completed:[Z

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/AgentAccessibilityService;[ZLjava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 1013
    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->this$0:Lcom/freebuff/screenagent/AgentAccessibilityService;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->val$completed:[Z

    iput-object p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelled(Landroid/accessibilityservice/GestureDescription;)V
    .locals 1

    .line 1022
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->val$completed:[Z

    const/4 v0, 0x0

    aput-boolean v0, p1, v0

    .line 1023
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1024
    return-void
.end method

.method public onCompleted(Landroid/accessibilityservice/GestureDescription;)V
    .locals 2

    .line 1016
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->val$completed:[Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 1017
    iget-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1018
    return-void
.end method
