.class public final Lcom/freebuff/screenagent/CopyLogClickListener;
.super Ljava/lang/Object;
.source "CopyLogClickListener.java"
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final panel:Lcom/freebuff/screenagent/ChatPanel;


# direct methods
.method public constructor <init>(Lcom/freebuff/screenagent/ChatPanel;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/CopyLogClickListener;->panel:Lcom/freebuff/screenagent/ChatPanel;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/freebuff/screenagent/CopyLogClickListener;->panel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->copyLog()V

    :cond_0
    return-void
.end method
