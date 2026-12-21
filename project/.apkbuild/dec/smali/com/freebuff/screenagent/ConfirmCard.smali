.class public final Lcom/freebuff/screenagent/ConfirmCard;
.super Ljava/lang/Object;
.source "ConfirmCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/ConfirmCard$Callback;,
        Lcom/freebuff/screenagent/ConfirmCard$Decision;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)Landroid/view/View;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/freebuff/screenagent/ConfirmCard$Callback;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    .line 26
    move-object/from16 v6, p0

    move-object/from16 v7, p3

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 28
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v6, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v6, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v6, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v8, v1, v2, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 29
    const v0, -0xede5d0

    const/high16 v1, 0x41c00000    # 24.0f

    const v2, -0xd3c5a1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v6, v0, v1, v2, v11}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 30
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v6, v0}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 31
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 33
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 34
    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 35
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 37
    const-string v3, "!"

    const v4, -0xf4efe0

    invoke-static {v6, v3, v0, v4, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 38
    const/16 v13, 0x11

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 39
    const/16 v4, -0x47b3

    invoke-static {v6, v4}, Lcom/freebuff/screenagent/Ui;->oval(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 40
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-static {v6, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v6, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 41
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 43
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 44
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 45
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v4, v12, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 46
    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 47
    const-string v5, "Approve this action?"

    const/high16 v13, 0x41980000    # 19.0f

    const v0, -0xd0a01

    invoke-static {v6, v5, v13, v0, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 48
    const-string v13, "Screen Agent wants to do something that may be hard to undo."

    const v0, -0x645737

    invoke-static {v6, v13, v15, v0, v12}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 49
    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {v6, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v13, v12, v0, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 50
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 57
    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 58
    const v1, -0xe4dabe

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v6, v1, v3, v2, v11}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 59
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 60
    invoke-static {v6, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 62
    const v2, -0xb21e30

    const-string v3, "PLANNED ACTION"

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v6, v3, v5, v2, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 63
    const v3, 0x3dcccccd    # 0.1f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 64
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    invoke-static/range {p1 .. p1}, Lcom/freebuff/screenagent/Actions;->describe(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0xd0a01

    invoke-static {v6, v2, v3, v4, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 67
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v6, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v12, v3, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 68
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    invoke-static/range {p1 .. p1}, Lcom/freebuff/screenagent/Actions;->detail(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    .line 71
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 72
    const v3, -0x645737

    invoke-static {v6, v2, v15, v3, v12}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 73
    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v6, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v12, v3, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 74
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 76
    :cond_0
    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    const/high16 v4, 0x40000000    # 2.0f

    if-eqz p2, :cond_3

    .line 79
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 80
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 81
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u2022  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    const/16 v3, -0x2660

    invoke-static {v6, v1, v2, v3, v12}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 82
    invoke-static {v6, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v12, v2, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 83
    invoke-static {v6, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 84
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    goto :goto_0

    .line 88
    :cond_3
    const-string v0, "Approve only if you trust this step. Deny lets the agent try another way. Dismiss closes this prompt."

    const v1, -0x8e7e58

    invoke-static {v6, v0, v15, v1, v12}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 89
    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v12, v1, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 90
    invoke-static {v6, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 91
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 95
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 96
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v6, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 98
    const v16, -0xd0a01

    const/high16 v17, 0x41600000    # 14.0f

    const-string v1, "Deny"

    const v18, -0xdacdab

    const v19, -0xcbbc96

    move-object/from16 v0, p0

    move-object v13, v2

    move/from16 v2, v18

    move-object/from16 v20, v3

    move/from16 v3, v19

    move/from16 v4, v16

    move/from16 v5, v17

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    .line 99
    const/4 v5, 0x2

    invoke-virtual {v0, v5, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 100
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 101
    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 102
    new-instance v1, Lcom/freebuff/screenagent/ConfirmCard$$ExternalSyntheticLambda0;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/ConfirmCard$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/ConfirmCard$Callback;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 104
    move-object/from16 v4, v20

    invoke-virtual {v4, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    const v16, -0xd4e1fb

    const-string v1, "Approve"

    const/16 v2, -0x47b3

    const v3, -0x195cc1

    move-object/from16 v0, p0

    move-object/from16 v21, v4

    move/from16 v4, v16

    move v11, v5

    move/from16 v5, v17

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    .line 107
    invoke-virtual {v0, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 108
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 109
    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v6, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    new-instance v1, Lcom/freebuff/screenagent/ConfirmCard$$ExternalSyntheticLambda1;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/ConfirmCard$$ExternalSyntheticLambda1;-><init>(Lcom/freebuff/screenagent/ConfirmCard$Callback;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v12, v14, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 112
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 113
    move-object/from16 v2, v21

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    invoke-virtual {v8, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    const-string v0, "Dismiss"

    const v1, -0x9b84

    invoke-static {v6, v0, v15, v1, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 117
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 118
    invoke-static {v6, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v12, v1, v12, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 119
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 120
    new-instance v1, Lcom/freebuff/screenagent/ConfirmCard$$ExternalSyntheticLambda2;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/ConfirmCard$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/ConfirmCard$Callback;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    return-object v8
.end method

.method static synthetic lambda$build$0(Lcom/freebuff/screenagent/ConfirmCard$Callback;Landroid/view/View;)V
    .locals 0

    .line 102
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-interface {p0, p1}, Lcom/freebuff/screenagent/ConfirmCard$Callback;->onDecision(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    return-void
.end method

.method static synthetic lambda$build$1(Lcom/freebuff/screenagent/ConfirmCard$Callback;Landroid/view/View;)V
    .locals 0

    .line 110
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->APPROVE:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-interface {p0, p1}, Lcom/freebuff/screenagent/ConfirmCard$Callback;->onDecision(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    return-void
.end method

.method static synthetic lambda$build$2(Lcom/freebuff/screenagent/ConfirmCard$Callback;Landroid/view/View;)V
    .locals 0

    .line 120
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-interface {p0, p1}, Lcom/freebuff/screenagent/ConfirmCard$Callback;->onDecision(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    return-void
.end method
