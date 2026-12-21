.class public final synthetic Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/ChatPanel;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/ChatPanel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda7;->f$0:Lcom/freebuff/screenagent/ChatPanel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda7;->f$0:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->lambda$scrollToBottom$7$com-freebuff-screenagent-ChatPanel()V

    return-void
.end method
