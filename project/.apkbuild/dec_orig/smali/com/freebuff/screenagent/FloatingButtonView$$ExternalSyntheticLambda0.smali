.class public final synthetic Lcom/freebuff/screenagent/FloatingButtonView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/FloatingButtonView;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/FloatingButtonView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/FloatingButtonView$$ExternalSyntheticLambda0;->f$0:Lcom/freebuff/screenagent/FloatingButtonView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView$$ExternalSyntheticLambda0;->f$0:Lcom/freebuff/screenagent/FloatingButtonView;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/FloatingButtonView;->lambda$updateAnimator$0$com-freebuff-screenagent-FloatingButtonView(Landroid/animation/ValueAnimator;)V

    return-void
.end method
