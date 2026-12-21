.class public interface abstract Lcom/freebuff/screenagent/SelectionView$Listener;
.super Ljava/lang/Object;
.source "SelectionView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/SelectionView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onCancel()V
.end method

.method public abstract onElementSelected(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V
.end method

.method public abstract onRegionSelected(Landroid/graphics/Rect;)V
.end method

.method public abstract probeAt(FF)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;
.end method
