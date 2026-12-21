.class public final synthetic Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Ljava/lang/Object;

.field public final synthetic f$1:Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;

.field public final synthetic f$2:[Ljava/lang/Throwable;

.field public final synthetic f$3:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>([Ljava/lang/Object;Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$0:[Ljava/lang/Object;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$1:Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;

    iput-object p3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$2:[Ljava/lang/Throwable;

    iput-object p4, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$3:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$0:[Ljava/lang/Object;

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$1:Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;

    iget-object v2, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$2:[Ljava/lang/Throwable;

    iget-object v3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;->f$3:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0, v1, v2, v3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->lambda$onMain$0([Ljava/lang/Object;Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
