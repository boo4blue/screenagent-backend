.class public Lcom/freebuff/screenagent/SelectionView;
.super Landroid/view/View;
.source "SelectionView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/SelectionView$Listener;
    }
.end annotation


# instance fields
.field private final chipFillPaint:Landroid/graphics/Paint;

.field private final crosshairPaint:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

.field private lastX:F

.field private lastY:F

.field private listener:Lcom/freebuff/screenagent/SelectionView$Listener;

.field private region:Landroid/graphics/Rect;

.field private regionMode:Z

.field private final slop:F

.field private startX:F

.field private startY:F

.field private final strokePaint:Landroid/graphics/Paint;

.field private final textPaint:Landroid/graphics/Paint;

.field private touching:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/freebuff/screenagent/SelectionView$Listener;)V
    .locals 2

    .line 41
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->fillPaint:Landroid/graphics/Paint;

    .line 28
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    .line 30
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->chipFillPaint:Landroid/graphics/Paint;

    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/SelectionView;->touching:Z

    .line 35
    iput-boolean v0, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    .line 42
    iput-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    .line 43
    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p1, p2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p2

    iput p2, p0, Lcom/freebuff/screenagent/SelectionView;->slop:F

    .line 44
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 45
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->fillPaint:Landroid/graphics/Paint;

    const v0, 0x339b8cff

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 48
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    const v0, -0x4b5801

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 50
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 51
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const v0, -0x66647301

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 52
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    iget-object p2, p0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x41380000    # 11.5f

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 54
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 55
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->chipFillPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->chipFillPaint:Landroid/graphics/Paint;

    const p2, -0xdede5d0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 57
    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/SelectionView;->setFocusable(Z)V

    .line 58
    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/SelectionView;->setFocusableInTouchMode(Z)V

    .line 59
    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/SelectionView;->setClickable(Z)V

    .line 60
    const-string p1, "Selection mode. Tap an element or drag a region. Press Back to cancel."

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/SelectionView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 61
    return-void
.end method

.method private makeRegion(FFFF)Landroid/graphics/Rect;
    .locals 5

    .line 230
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 231
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getWidth()I

    move-result v1

    const/4 v2, 0x0

    aget v3, v0, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 232
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getHeight()I

    move-result v3

    const/4 v4, 0x1

    aget v0, v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 233
    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 234
    invoke-static {p2, p4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 235
    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 236
    invoke-static {p2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 237
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3, v3, v4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p3
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 242
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 243
    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6f

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 247
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 244
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {p1}, Lcom/freebuff/screenagent/SelectionView$Listener;->onCancel()V

    .line 245
    :cond_2
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 69
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 70
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 71
    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/SelectionView;->getLocationOnScreen([I)V

    .line 72
    const/4 v2, 0x0

    aget v2, v1, v2

    int-to-float v8, v2

    .line 73
    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v9, v1

    .line 74
    const/high16 v1, 0x24000000

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 77
    iget-boolean v1, v0, Lcom/freebuff/screenagent/SelectionView;->touching:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    if-nez v1, :cond_0

    .line 78
    iget v1, v0, Lcom/freebuff/screenagent/SelectionView;->lastX:F

    sub-float v4, v1, v8

    .line 79
    iget v1, v0, Lcom/freebuff/screenagent/SelectionView;->lastY:F

    sub-float v10, v1, v9

    .line 80
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 81
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    iget-object v6, v0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v3, v10

    move v5, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 84
    :cond_0
    nop

    .line 85
    nop

    .line 86
    iget-boolean v1, v0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    if-eqz v1, :cond_1

    .line 87
    iget-object v10, v0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    .line 88
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00d7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " px"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 89
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const v2, 0x66b4a7ff

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 90
    iget v1, v0, Lcom/freebuff/screenagent/SelectionView;->lastX:F

    sub-float v4, v1, v8

    .line 91
    iget v1, v0, Lcom/freebuff/screenagent/SelectionView;->lastY:F

    sub-float v12, v1, v9

    .line 92
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v2, v4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 93
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    iget-object v6, v0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move v3, v12

    move v5, v12

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 94
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->crosshairPaint:Landroid/graphics/Paint;

    const v2, -0x66647301

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    goto :goto_2

    :cond_1
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    iget-object v1, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    if-eqz v1, :cond_4

    .line 96
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    iget-object v10, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    .line 97
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    iget-object v1, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    iget-object v1, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    iget-object v1, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    goto :goto_1

    :cond_3
    :goto_0
    const-string v1, "Element"

    :goto_1
    const/16 v2, 0x24

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    goto :goto_2

    .line 100
    :cond_4
    const/4 v10, 0x0

    move-object v11, v10

    :goto_2
    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v10, :cond_6

    .line 101
    iget v4, v10, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    sub-float/2addr v4, v8

    .line 102
    iget v5, v10, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    sub-float/2addr v5, v9

    .line 103
    iget v6, v10, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    sub-float/2addr v6, v8

    .line 104
    iget v8, v10, Landroid/graphics/Rect;->bottom:I

    int-to-float v8, v8

    sub-float/2addr v8, v9

    .line 105
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v4, v5, v6, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 106
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v6

    .line 107
    iget-object v10, v0, Lcom/freebuff/screenagent/SelectionView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v6, v6, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 108
    iget-object v10, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v6, v6, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 110
    if-eqz v11, :cond_6

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    .line 111
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v6

    .line 112
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v9, v10}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v9

    .line 113
    iget-object v12, v0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v12

    .line 114
    iget-object v13, v0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v13}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v13

    .line 115
    iget v14, v13, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v15, v13, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v14, v15

    .line 116
    mul-float v15, v6, v3

    add-float/2addr v12, v15

    .line 117
    mul-float v15, v9, v3

    add-float/2addr v14, v15

    .line 118
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v15

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v15, v3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v15

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v12

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v15, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 119
    sub-float/2addr v5, v14

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v10}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    sub-float/2addr v5, v2

    .line 120
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    cmpg-float v2, v5, v2

    if-gez v2, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v10}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v8, v2

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v14

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    sub-float/2addr v2, v3

    invoke-static {v8, v2}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 121
    :cond_5
    new-instance v2, Landroid/graphics/RectF;

    add-float/2addr v12, v1

    add-float/2addr v14, v5

    invoke-direct {v2, v1, v5, v12, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 122
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v8

    iget-object v4, v0, Lcom/freebuff/screenagent/SelectionView;->chipFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v8, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 123
    iget-object v3, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v4, v8}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 124
    iget-object v3, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    const v4, -0x7f647301

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v8

    iget-object v4, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v8, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 126
    iget-object v2, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 127
    iget-object v2, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    const v3, -0x4b5801

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 128
    add-float/2addr v1, v6

    add-float/2addr v5, v9

    iget v2, v13, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v5, v2

    iget-object v2, v0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v1, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 133
    :cond_6
    nop

    .line 134
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v2, v3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 135
    iget-object v1, v0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    const-string v2, "Tap an element or drag a region  \u00b7  Back cancels"

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 136
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    .line 137
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v4, v5}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v4

    .line 138
    iget-object v5, v0, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v5

    .line 139
    iget v6, v5, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v8, v5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v6, v8

    .line 140
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v9, v10}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v9

    sub-float/2addr v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    mul-float v10, v3, v9

    add-float v11, v1, v10

    invoke-static {v8, v11}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 141
    mul-float/2addr v4, v9

    add-float/2addr v4, v6

    .line 142
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getWidth()I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v11, v8

    div-float/2addr v11, v9

    .line 143
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v12, 0x42400000    # 48.0f

    invoke-static {v9, v12}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lcom/freebuff/screenagent/Ui;->statusBarHeight(Landroid/content/Context;)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v13

    const/high16 v14, 0x41900000    # 18.0f

    invoke-static {v13, v14}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v13

    add-float/2addr v12, v13

    invoke-static {v9, v12}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 144
    new-instance v12, Landroid/graphics/RectF;

    add-float v13, v11, v8

    add-float v14, v9, v4

    invoke-direct {v12, v11, v9, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 145
    move-object/from16 v16, v2

    const/high16 v15, 0x40000000    # 2.0f

    div-float v2, v4, v15

    iget-object v15, v0, Lcom/freebuff/screenagent/SelectionView;->chipFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v2, v2, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 146
    iget-object v15, v0, Lcom/freebuff/screenagent/SelectionView;->strokePaint:Landroid/graphics/Paint;

    .line 147
    invoke-virtual/range {p0 .. p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v0

    move-object/from16 v17, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v0, v5}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {v15, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 148
    const v0, 0x669b8cff

    invoke-virtual {v15, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 149
    invoke-virtual {v7, v12, v2, v2, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 150
    sub-float v0, v8, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    add-float/2addr v0, v11

    .line 151
    sub-float/2addr v8, v10

    cmpl-float v1, v1, v8

    if-lez v1, :cond_7

    add-float v0, v11, v3

    .line 152
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 153
    add-float/2addr v11, v3

    sub-float/2addr v13, v3

    invoke-virtual {v7, v11, v9, v13, v14}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 154
    sub-float/2addr v4, v6

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v4, v1

    add-float/2addr v9, v4

    move-object/from16 v1, v17

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v9, v1

    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/freebuff/screenagent/SelectionView;->textPaint:Landroid/graphics/Paint;

    move-object/from16 v3, v16

    invoke-virtual {v7, v3, v0, v9, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 155
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 156
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    .line 160
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    .line 161
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    .line 162
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_0

    .line 225
    return v3

    .line 217
    :pswitch_0
    iput-boolean v2, p0, Lcom/freebuff/screenagent/SelectionView;->touching:Z

    .line 218
    iput-boolean v2, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    .line 219
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    .line 220
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    .line 221
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->invalidate()V

    .line 222
    return v3

    .line 175
    :pswitch_1
    iput v0, p0, Lcom/freebuff/screenagent/SelectionView;->lastX:F

    .line 176
    iput v1, p0, Lcom/freebuff/screenagent/SelectionView;->lastY:F

    .line 177
    iget-boolean p1, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    if-nez p1, :cond_0

    iget p1, p0, Lcom/freebuff/screenagent/SelectionView;->startX:F

    sub-float p1, v0, p1

    float-to-double v5, p1

    iget p1, p0, Lcom/freebuff/screenagent/SelectionView;->startY:F

    sub-float p1, v1, p1

    float-to-double v7, p1

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    iget p1, p0, Lcom/freebuff/screenagent/SelectionView;->slop:F

    float-to-double v7, p1

    cmpl-double p1, v5, v7

    if-lez p1, :cond_0

    .line 178
    iput-boolean v3, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    .line 179
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    .line 181
    :cond_0
    iget-boolean p1, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/freebuff/screenagent/SelectionView;->startX:F

    iget v2, p0, Lcom/freebuff/screenagent/SelectionView;->startY:F

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/freebuff/screenagent/SelectionView;->makeRegion(FFFF)Landroid/graphics/Rect;

    move-result-object p1

    iput-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    .line 182
    :cond_1
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->invalidate()V

    .line 183
    return v3

    .line 186
    :pswitch_2
    iput-boolean v2, p0, Lcom/freebuff/screenagent/SelectionView;->touching:Z

    .line 187
    iget-boolean p1, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    const/high16 v2, 0x41c00000    # 24.0f

    if-eqz p1, :cond_5

    .line 188
    iget p1, p0, Lcom/freebuff/screenagent/SelectionView;->startX:F

    iget v5, p0, Lcom/freebuff/screenagent/SelectionView;->startY:F

    invoke-direct {p0, p1, v5, v0, v1}, Lcom/freebuff/screenagent/SelectionView;->makeRegion(FFFF)Landroid/graphics/Rect;

    move-result-object p1

    .line 189
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    .line 190
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    .line 191
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->invalidate()V

    .line 192
    iget-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    if-eqz v4, :cond_4

    .line 193
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    if-lt v4, v5, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    if-lt v4, v5, :cond_2

    .line 194
    iget-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {v0, p1}, Lcom/freebuff/screenagent/SelectionView$Listener;->onRegionSelected(Landroid/graphics/Rect;)V

    goto :goto_0

    .line 197
    :cond_2
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {p1, v0, v1}, Lcom/freebuff/screenagent/SelectionView$Listener;->probeAt(FF)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object p1

    .line 198
    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {v0, p1}, Lcom/freebuff/screenagent/SelectionView$Listener;->onElementSelected(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V

    goto :goto_0

    .line 199
    :cond_3
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v4

    sub-float v4, v0, v4

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v1, v5

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v0, v6

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v1, v2

    invoke-direct {p0, v4, v5, v0, v1}, Lcom/freebuff/screenagent/SelectionView;->makeRegion(FFFF)Landroid/graphics/Rect;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/freebuff/screenagent/SelectionView$Listener;->onRegionSelected(Landroid/graphics/Rect;)V

    .line 202
    :cond_4
    :goto_0
    return v3

    .line 204
    :cond_5
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    goto :goto_1

    :cond_6
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    if-nez p1, :cond_7

    move-object p1, v4

    goto :goto_1

    :cond_7
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {p1, v0, v1}, Lcom/freebuff/screenagent/SelectionView$Listener;->probeAt(FF)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object p1

    .line 205
    :goto_1
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    .line 206
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->invalidate()V

    .line 207
    iget-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    if-eqz v4, :cond_9

    .line 208
    if-eqz p1, :cond_8

    iget-object v4, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    if-eqz v4, :cond_8

    iget-object v4, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-lez v4, :cond_8

    iget-object v4, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-lez v4, :cond_8

    .line 209
    iget-object v0, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {v0, p1}, Lcom/freebuff/screenagent/SelectionView$Listener;->onElementSelected(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V

    goto :goto_2

    .line 211
    :cond_8
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v4

    sub-float v4, v0, v4

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v5

    sub-float v5, v1, v5

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v6

    add-float/2addr v0, v6

    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v1, v2

    invoke-direct {p0, v4, v5, v0, v1}, Lcom/freebuff/screenagent/SelectionView;->makeRegion(FFFF)Landroid/graphics/Rect;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/freebuff/screenagent/SelectionView$Listener;->onRegionSelected(Landroid/graphics/Rect;)V

    .line 214
    :cond_9
    :goto_2
    return v3

    .line 164
    :pswitch_3
    iput-boolean v3, p0, Lcom/freebuff/screenagent/SelectionView;->touching:Z

    .line 165
    iput-boolean v2, p0, Lcom/freebuff/screenagent/SelectionView;->regionMode:Z

    .line 166
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->region:Landroid/graphics/Rect;

    .line 167
    iput v0, p0, Lcom/freebuff/screenagent/SelectionView;->lastX:F

    iput v0, p0, Lcom/freebuff/screenagent/SelectionView;->startX:F

    .line 168
    iput v1, p0, Lcom/freebuff/screenagent/SelectionView;->lastY:F

    iput v1, p0, Lcom/freebuff/screenagent/SelectionView;->startY:F

    .line 169
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    if-nez p1, :cond_a

    goto :goto_3

    :cond_a
    iget-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-interface {p1, v0, v1}, Lcom/freebuff/screenagent/SelectionView$Listener;->probeAt(FF)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object v4

    :goto_3
    iput-object v4, p0, Lcom/freebuff/screenagent/SelectionView;->hover:Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    .line 170
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/SelectionView;->performHapticFeedback(I)Z

    .line 171
    invoke-virtual {p0}, Lcom/freebuff/screenagent/SelectionView;->invalidate()V

    .line 172
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setListener(Lcom/freebuff/screenagent/SelectionView$Listener;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/freebuff/screenagent/SelectionView;->listener:Lcom/freebuff/screenagent/SelectionView$Listener;

    .line 65
    return-void
.end method
