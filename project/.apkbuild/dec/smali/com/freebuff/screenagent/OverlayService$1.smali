.class Lcom/freebuff/screenagent/OverlayService$1;
.super Ljava/lang/Object;
.source "OverlayService.java"

# interfaces
.implements Lcom/freebuff/screenagent/ChatPanel$Listener;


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

    .line 163
    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClearLog()V
    .locals 3

    .line 194
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/LocalLog;->clear(Landroid/content/Context;)V

    .line 195
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v1}, Lcom/freebuff/screenagent/LocalLog;->formatAll(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/freebuff/screenagent/ChatPanel;->showLog(ZLjava/lang/String;)V

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    const-string v1, "Local action log cleared."

    invoke-static {v0, v1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 197
    return-void
.end method

.method public onClose()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/freebuff/screenagent/OverlayService;->access$300(Lcom/freebuff/screenagent/OverlayService;Z)V

    .line 183
    return-void
.end method

.method public onRemoveSelection(Ljava/lang/String;)V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0, p1}, Lcom/freebuff/screenagent/OverlayService;->access$200(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V

    .line 178
    return-void
.end method

.method public onSend(Ljava/lang/String;)V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$000(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/AgentRunner;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$000(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/AgentRunner;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/AgentRunner;->start(Ljava/lang/String;)Z

    .line 167
    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$000(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/AgentRunner;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$000(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/AgentRunner;

    move-result-object v0

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$000(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/AgentRunner;

    move-result-object v0

    const-string v1, "chat Stop button"

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/AgentRunner;->stopWithSource(Ljava/lang/String;)V

    goto :goto_0

    .line 172
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    const-string v1, "No task is running."

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 173
    :cond_1
    :goto_0
    return-void
.end method

.method public onToggleLog()V
    .locals 3

    .line 187
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->isLogVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/freebuff/screenagent/ChatPanel;->showLog(ZLjava/lang/String;)V

    goto :goto_0

    .line 189
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v0}, Lcom/freebuff/screenagent/OverlayService;->access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;

    move-result-object v0

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService$1;->this$0:Lcom/freebuff/screenagent/OverlayService;

    invoke-static {v1}, Lcom/freebuff/screenagent/LocalLog;->formatAll(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/freebuff/screenagent/ChatPanel;->showLog(ZLjava/lang/String;)V

    .line 190
    :goto_0
    return-void
.end method
