.class public Lcom/freebuff/screenagent/FloatingButtonView;
.super Landroid/view/View;
.source "FloatingButtonView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/FloatingButtonView$Mode;
    }
.end annotation


# instance fields
.field private animator:Landroid/animation/ValueAnimator;

.field private final edgePaint:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final iconPaint:Landroid/graphics/Paint;

.field private mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

.field private pulse:F

.field private final ringPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 28
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    sget-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    .line 19
    const/4 v0, 0x0

    iput v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->pulse:F

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->ringPaint:Landroid/graphics/Paint;

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->iconPaint:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->edgePaint:Landroid/graphics/Paint;

    .line 29
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->iconPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 30
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->iconPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 31
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->ringPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->ringPaint:Landroid/graphics/Paint;

    const v2, 0x3fe66666    # 1.8f

    invoke-static {p1, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 33
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->edgePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 34
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->edgePaint:Landroid/graphics/Paint;

    const v2, 0x3f8ccccd    # 1.1f

    invoke-static {p1, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 35
    iget-object p1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->edgePaint:Landroid/graphics/Paint;

    const v0, 0x55ffffff    # 3.518437E13f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 36
    const-string p1, "Screen Agent. Tap for menu. Hold for chat."

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/FloatingButtonView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 37
    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setClickable(Z)V

    .line 38
    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setFocusable(Z)V

    .line 39
    return-void
.end method

.method private starPath(FFFF)Landroid/graphics/Path;
    .locals 9

    .line 144
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 145
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_2

    .line 146
    mul-int/lit8 v2, v1, 0x2d

    add-int/lit8 v2, v2, -0x5a

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 147
    rem-int/lit8 v4, v1, 0x2

    if-nez v4, :cond_0

    move v4, p3

    goto :goto_1

    :cond_0
    move v4, p4

    .line 148
    :goto_1
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    float-to-double v7, v4

    mul-double/2addr v5, v7

    double-to-float v4, v5

    add-float/2addr v4, p1

    .line 149
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v2, v7

    double-to-float v2, v2

    add-float/2addr v2, p2

    .line 150
    if-nez v1, :cond_1

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    .line 151
    :cond_1
    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 145
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 153
    :cond_2
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 154
    return-object v0
.end method

.method private updateAnimator()V
    .locals 7

    .line 54
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v0, v1, :cond_1

    .line 55
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    .line 59
    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->pulse:F

    .line 60
    return-void

    .line 62
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x5dc

    const-wide/16 v3, 0x514

    if-nez v0, :cond_3

    .line 63
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    .line 64
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    iget-object v5, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v6, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v5, v6, :cond_2

    goto :goto_0

    :cond_2
    move-wide v1, v3

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 65
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 66
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 67
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/freebuff/screenagent/FloatingButtonView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/FloatingButtonView$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/FloatingButtonView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 71
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_2

    .line 73
    :cond_3
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    iget-object v5, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v6, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v5, v6, :cond_4

    goto :goto_1

    :cond_4
    move-wide v1, v3

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 75
    :goto_2
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public getMode()Lcom/freebuff/screenagent/FloatingButtonView$Mode;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    return-object v0
.end method

.method synthetic lambda$updateAnimator$0$com-freebuff-screenagent-FloatingButtonView(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 68
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->pulse:F

    .line 69
    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->invalidate()V

    .line 70
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 88
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 89
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->updateAnimator()V

    .line 90
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 79
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 80
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 82
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    .line 84
    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 94
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 95
    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 96
    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 97
    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v0, v2

    .line 98
    div-float v2, v1, v2

    .line 99
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3ec00000    # 0.375f

    mul-float/2addr v0, v1

    .line 101
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v4, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-eq v1, v4, :cond_1

    .line 102
    const/4 v1, 0x0

    :goto_0
    const/4 v4, 0x2

    if-ge v1, v4, :cond_1

    .line 103
    iget v4, p0, Lcom/freebuff/screenagent/FloatingButtonView;->pulse:F

    int-to-float v5, v1

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    rem-float/2addr v4, v5

    .line 104
    mul-float v6, v4, v0

    const v7, 0x3f147ae1    # 0.58f

    mul-float/2addr v6, v7

    add-float/2addr v6, v0

    .line 105
    const/high16 v7, 0x42f00000    # 120.0f

    sub-float/2addr v5, v4

    mul-float/2addr v5, v7

    float-to-int v4, v5

    .line 106
    iget-object v5, p0, Lcom/freebuff/screenagent/FloatingButtonView;->ringPaint:Landroid/graphics/Paint;

    iget-object v7, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v8, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v7, v8, :cond_0

    const v7, -0x9b84

    goto :goto_1

    :cond_0
    const v7, -0x647301

    :goto_1
    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 107
    iget-object v5, p0, Lcom/freebuff/screenagent/FloatingButtonView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 108
    iget-object v4, p0, Lcom/freebuff/screenagent/FloatingButtonView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v6, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 102
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 113
    :cond_1
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 114
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x3d000000    # 0.03125f

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 115
    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v5, 0x3fcccccd    # 1.6f

    invoke-static {v1, v5}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x3f99999a    # 1.2f

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v5, v0

    iget-object v6, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 119
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v5, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v1, v5, :cond_2

    .line 120
    nop

    .line 121
    const/16 v1, -0x7f6c

    const v5, -0x1dc2a5

    move v11, v1

    move v12, v5

    goto :goto_2

    .line 122
    :cond_2
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v5, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->LISTENING:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v1, v5, :cond_3

    .line 123
    nop

    .line 124
    const v1, -0x7c1301

    const v5, -0xa48b01

    move v11, v1

    move v12, v5

    goto :goto_2

    .line 126
    :cond_3
    nop

    .line 127
    const v1, -0x5f6c01

    const v5, -0x95ad10

    move v11, v1

    move v12, v5

    .line 129
    :goto_2
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    sub-float v7, v3, v0

    sub-float v8, v2, v0

    add-float v9, v3, v0

    add-float v10, v2, v0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v6, v5

    invoke-direct/range {v6 .. v13}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 130
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 131
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 132
    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v4, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    sub-float v1, v0, v1

    iget-object v4, p0, Lcom/freebuff/screenagent/FloatingButtonView;->edgePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 134
    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    sget-object v4, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v1, v4, :cond_4

    .line 135
    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v0, v1

    .line 136
    new-instance v1, Landroid/graphics/RectF;

    sub-float v4, v3, v0

    sub-float v5, v2, v0

    add-float/2addr v3, v0

    add-float/2addr v2, v0

    invoke-direct {v1, v4, v5, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 137
    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/freebuff/screenagent/FloatingButtonView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 138
    goto :goto_3

    .line 139
    :cond_4
    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v0

    const v4, 0x3e75c28f    # 0.24f

    mul-float/2addr v0, v4

    invoke-direct {p0, v3, v2, v1, v0}, Lcom/freebuff/screenagent/FloatingButtonView;->starPath(FFFF)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->iconPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 141
    :goto_3
    return-void
.end method

.method public setMode(Lcom/freebuff/screenagent/FloatingButtonView$Mode;)V
    .locals 1

    .line 46
    if-nez p1, :cond_0

    sget-object p1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/FloatingButtonView;->animator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    if-eq p1, v0, :cond_1

    return-void

    .line 48
    :cond_1
    iput-object p1, p0, Lcom/freebuff/screenagent/FloatingButtonView;->mode:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    .line 49
    invoke-direct {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->updateAnimator()V

    .line 50
    invoke-virtual {p0}, Lcom/freebuff/screenagent/FloatingButtonView;->invalidate()V

    .line 51
    return-void
.end method
