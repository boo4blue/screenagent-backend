.class public interface abstract Lcom/freebuff/screenagent/ChatPanel$Listener;
.super Ljava/lang/Object;
.source "ChatPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/ChatPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onClearLog()V
.end method

.method public abstract onClose()V
.end method

.method public abstract onRemoveSelection(Ljava/lang/String;)V
.end method

.method public abstract onSend(Ljava/lang/String;)V
.end method

.method public abstract onStop()V
.end method

.method public abstract onToggleLog()V
.end method
