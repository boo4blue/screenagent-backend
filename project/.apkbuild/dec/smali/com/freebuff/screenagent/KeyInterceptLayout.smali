.class public Lcom/freebuff/screenagent/KeyInterceptLayout;
.super Landroid/widget/FrameLayout;
.source "KeyInterceptLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;
    }
.end annotation


# instance fields
.field private backListener:Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 18
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 26
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 27
    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 28
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/KeyInterceptLayout;->backListener:Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;

    if-eqz p1, :cond_2

    .line 29
    iget-object p1, p0, Lcom/freebuff/screenagent/KeyInterceptLayout;->backListener:Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;

    invoke-interface {p1}, Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;->onBack()Z

    .line 31
    :cond_2
    return v0
.end method

.method public setBackListener(Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/freebuff/screenagent/KeyInterceptLayout;->backListener:Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;

    .line 22
    return-void
.end method
