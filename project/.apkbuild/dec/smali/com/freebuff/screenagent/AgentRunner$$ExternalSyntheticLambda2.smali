.class public final synthetic Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/Settings$Snapshot;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/Settings$Snapshot;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;->f$0:Lcom/freebuff/screenagent/Settings$Snapshot;

    iput-object p2, p0, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;->f$0:Lcom/freebuff/screenagent/Settings$Snapshot;

    iget-object v1, p0, Lcom/freebuff/screenagent/AgentRunner$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/freebuff/screenagent/AgentRunner;->lambda$finishStopped$3(Lcom/freebuff/screenagent/Settings$Snapshot;Ljava/lang/String;)V

    return-void
.end method
