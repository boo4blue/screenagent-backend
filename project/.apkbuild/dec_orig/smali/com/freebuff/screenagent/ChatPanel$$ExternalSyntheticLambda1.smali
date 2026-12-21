.class public final synthetic Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/ChatPanel;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/ChatPanel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda1;->f$0:Lcom/freebuff/screenagent/ChatPanel;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda1;->f$0:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/ChatPanel;->lambda$startTypingAnimator$5$com-freebuff-screenagent-ChatPanel(Landroid/animation/ValueAnimator;)V

    return-void
.end method
