.class public Lcom/freebuff/screenagent/AutoApproveListener;
.super Ljava/lang/Object;

.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/freebuff/screenagent/Settings;->setAutoApprove(Landroid/content/Context;Z)V

    return-void
.end method
