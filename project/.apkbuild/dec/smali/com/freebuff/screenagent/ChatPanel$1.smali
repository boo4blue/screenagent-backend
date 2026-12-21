.class Lcom/freebuff/screenagent/ChatPanel$1;
.super Ljava/lang/Object;
.source "ChatPanel.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/freebuff/screenagent/ChatPanel;-><init>(Landroid/content/Context;Lcom/freebuff/screenagent/ChatPanel$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/freebuff/screenagent/ChatPanel;


# direct methods
.method constructor <init>(Lcom/freebuff/screenagent/ChatPanel;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/freebuff/screenagent/ChatPanel$1;->this$0:Lcom/freebuff/screenagent/ChatPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 225
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel$1;->this$0:Lcom/freebuff/screenagent/ChatPanel;

    invoke-static {p1}, Lcom/freebuff/screenagent/ChatPanel;->access$000(Lcom/freebuff/screenagent/ChatPanel;)V

    .line 226
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 218
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 221
    return-void
.end method
