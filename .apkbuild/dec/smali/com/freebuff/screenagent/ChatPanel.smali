.class public Lcom/freebuff/screenagent/ChatPanel;
.super Ljava/lang/Object;
.source "ChatPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/ChatPanel$Listener;
    }
.end annotation


# instance fields
.field private busy:Z

.field private final chipsRow:Landroid/widget/LinearLayout;

.field private final chipsScroll:Landroid/widget/HorizontalScrollView;

.field private final contentFrame:Landroid/widget/FrameLayout;

.field private final ctx:Landroid/content/Context;

.field private final input:Landroid/widget/EditText;

.field private listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

.field private listening:Z

.field private final listeningDot:Landroid/widget/TextView;

.field private final logScroll:Landroid/widget/ScrollView;

.field private final logText:Landroid/widget/TextView;

.field private final logToggle:Landroid/widget/TextView;

.field private logVisible:Z

.field private final maxBubbleWidth:I

.field private maxSteps:I

.field private final messagesBox:Landroid/widget/LinearLayout;

.field private final messagesScroll:Landroid/widget/ScrollView;

.field private final root:Landroid/widget/LinearLayout;

.field private final sendButton:Landroid/widget/TextView;

.field private step:I

.field private final stopButton:Landroid/widget/TextView;

.field private final subtitleView:Landroid/widget/TextView;

.field private final titleView:Landroid/widget/TextView;

.field private typing:Z

.field private typingAnimator:Landroid/animation/ValueAnimator;

.field private typingLabel:Ljava/lang/String;

.field private final typingRow:Landroid/widget/LinearLayout;

.field private final typingText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/freebuff/screenagent/ChatPanel$Listener;)V
    .locals 20

    .line 67
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/freebuff/screenagent/ChatPanel;->typing:Z

    .line 60
    const-string v1, "Thinking"

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingLabel:Ljava/lang/String;

    .line 61
    iput-boolean v9, v0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    .line 62
    iput-boolean v9, v0, Lcom/freebuff/screenagent/ChatPanel;->listening:Z

    .line 63
    iput-boolean v9, v0, Lcom/freebuff/screenagent/ChatPanel;->logVisible:Z

    .line 64
    iput v9, v0, Lcom/freebuff/screenagent/ChatPanel;->step:I

    .line 65
    const/16 v1, 0xf

    iput v1, v0, Lcom/freebuff/screenagent/ChatPanel;->maxSteps:I

    .line 68
    iput-object v7, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    .line 69
    iput-object v8, v0, Lcom/freebuff/screenagent/ChatPanel;->listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    .line 71
    invoke-static/range {p1 .. p1}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v1

    aget v1, v1, v9

    .line 72
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    const/high16 v2, 0x43d70000    # 430.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 73
    const/high16 v2, 0x43200000    # 160.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    int-to-float v1, v1

    const v3, 0x3f51eb85    # 0.82f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/freebuff/screenagent/ChatPanel;->maxBubbleWidth:I

    .line 75
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    .line 76
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    const/4 v10, 0x1

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    const v11, -0xede5d0

    const/high16 v2, 0x41c00000    # 24.0f

    const v12, -0xd3c5a1

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v7, v11, v2, v12, v13}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 78
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    const/high16 v14, 0x41800000    # 16.0f

    invoke-static {v7, v14}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 79
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 80
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 83
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    const/16 v6, 0x10

    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v15, v1, v2, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 88
    const-string v1, "\u25cf"

    const/high16 v5, 0x41500000    # 13.0f

    const v3, -0xb21e30

    invoke-static {v7, v1, v5, v3, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->listeningDot:Landroid/widget/TextView;

    .line 89
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->listeningDot:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 90
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v1, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 91
    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v7, v12}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 92
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->listeningDot:Landroid/widget/TextView;

    invoke-virtual {v15, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    const-string v2, "Screen Agent"

    const v5, -0xd0a01

    invoke-static {v7, v2, v14, v5, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->titleView:Landroid/widget/TextView;

    .line 97
    const-string v2, "Ready"

    const/high16 v5, 0x41300000    # 11.0f

    const v12, -0x645737

    invoke-static {v7, v2, v5, v12, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    .line 98
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v7, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v9, v6, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 99
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->titleView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 102
    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    const-string v1, "Log"

    invoke-static {v7, v1, v4, v3, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    .line 105
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    const/16 v6, 0x11

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 106
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v14, 0x40e00000    # 7.0f

    invoke-static {v7, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 107
    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    const v18, -0xd3c5a1

    const/high16 v19, 0x3f800000    # 1.0f

    const v2, -0xe4dabe

    const v3, -0xdacdab

    const/high16 v4, 0x41300000    # 11.0f

    move-object/from16 v1, p1

    const v14, -0xb21e30

    const/high16 v14, 0x41400000    # 12.0f

    move-object v14, v5

    move/from16 v5, v18

    move v9, v6

    move/from16 v6, v19

    invoke-static/range {v1 .. v6}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 109
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    new-instance v2, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda2;

    invoke-direct {v2, v8}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/ChatPanel$Listener;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    const-string v1, "\u2715"

    const/high16 v2, 0x41700000    # 15.0f

    invoke-static {v7, v1, v2, v12, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v14

    .line 115
    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 116
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const v3, -0xe4dabe

    const/high16 v4, 0x41880000    # 17.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 117
    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 118
    const-string v1, "Close chat"

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 119
    new-instance v1, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda3;

    invoke-direct {v1, v8}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda3;-><init>(Lcom/freebuff/screenagent/ChatPanel$Listener;)V

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42080000    # 34.0f

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 123
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 124
    invoke-virtual {v15, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v2, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    invoke-static/range {p1 .. p1}, Lcom/freebuff/screenagent/Ui;->divider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->contentFrame:Landroid/widget/FrameLayout;

    .line 130
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-direct {v1, v14, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 131
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/freebuff/screenagent/ChatPanel;->contentFrame:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    .line 134
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v10}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 135
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 136
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 137
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    .line 138
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 139
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 140
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->contentFrame:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    .line 144
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 145
    const-string v1, "\u25cf  Thinking\u2026"

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v7, v1, v3, v12, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingText:Landroid/widget/TextView;

    .line 146
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingText:Landroid/widget/TextView;

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    const/high16 v3, 0x41100000    # 9.0f

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingText:Landroid/widget/TextView;

    const v2, -0xe4dabe

    const v3, -0xd3c5a1

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v7, v2, v4, v3, v13}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->typingText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    .line 152
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v10}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 153
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    const v2, -0xf1ead8

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 154
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 155
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    const/16 v12, 0x8

    invoke-virtual {v1, v12}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 156
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 158
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v6, v1, v3, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 160
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 161
    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    const/16 v2, 0x10

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 163
    const-string v2, "LOCAL ACTION LOG"

    const v3, -0xb21e30

    invoke-static {v7, v2, v15, v3, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 164
    const v3, 0x3dcccccd    # 0.1f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 165
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    const-string v1, "Clear"

    const v2, -0x9b84

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v7, v1, v4, v2, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 167
    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v7, v9}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v1, v2, v4, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 168
    const v9, -0xa4d5c5

    const/high16 v16, 0x3f800000    # 1.0f

    const v2, -0xc4e1d6

    const v4, -0xafd8c9

    const/high16 v17, 0x41100000    # 9.0f

    move-object/from16 v1, p1

    move-object v15, v3

    move v3, v4

    move/from16 v4, v17

    move-object v12, v5

    move v5, v9

    move-object v9, v6

    move/from16 v6, v16

    invoke-static/range {v1 .. v6}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    invoke-virtual {v15, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 170
    new-instance v1, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda4;

    invoke-direct {v1, v8}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda4;-><init>(Lcom/freebuff/screenagent/ChatPanel$Listener;)V

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "Copy"

    const v2, -0x9b84

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v7, v1, v4, v2, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v15, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const v2, -0xc4e1d6

    const v3, -0xafd8c9

    const/high16 v4, 0x41100000    # 9.0f

    const v5, -0xa4d5c5

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v1, v7

    invoke-static/range {v1 .. v6}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v15, v10}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance v1, Lcom/freebuff/screenagent/CopyLogClickListener;

    invoke-direct {v1, v0}, Lcom/freebuff/screenagent/CopyLogClickListener;-><init>(Lcom/freebuff/screenagent/ChatPanel;)V

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    const/high16 v1, 0x41380000    # 11.5f

    const v2, -0x382d12

    const-string v3, ""

    const/4 v4, 0x0

    invoke-static {v7, v3, v1, v2, v4}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    .line 177
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 178
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 179
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 180
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 181
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v14, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v9, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->contentFrame:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v7}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    .line 188
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 189
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 190
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const v2, -0xefe8d5

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 191
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsRow:Landroid/widget/LinearLayout;

    .line 192
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsRow:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 193
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsRow:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v3, v5, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 194
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsRow:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 199
    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 200
    const/16 v1, 0x50

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 201
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v9, v2, v4, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 202
    const v1, -0xede5d0

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 204
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    .line 205
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const/4 v2, 0x2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 206
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const v2, -0xd0a01

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 207
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const v2, -0x8e7e58

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 208
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const-string v2, "Tell the agent what to do\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const v2, -0xe4dabe

    const v4, -0xd3c5a1

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v7, v2, v5, v4, v13}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 210
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v12, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 211
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const/high16 v12, 0x42380000    # 46.0f

    invoke-static {v7, v12}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 212
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const/4 v4, 0x4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 213
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const v4, 0x24001

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 214
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 215
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 216
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    new-instance v5, Lcom/freebuff/screenagent/ChatPanel$1;

    invoke-direct {v5, v0}, Lcom/freebuff/screenagent/ChatPanel$1;-><init>(Lcom/freebuff/screenagent/ChatPanel;)V

    invoke-virtual {v1, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 228
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 229
    iget-object v4, v0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v9, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    const-string v1, "\u25a0 Stop"

    invoke-static {v7, v1, v2, v14, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    .line 232
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 233
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 234
    iget-object v13, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v2, -0x9b84

    const v3, -0x1fb59d

    const/high16 v4, 0x41700000    # 15.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 235
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 236
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 237
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    const-string v2, "Stop the agent"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 238
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    new-instance v2, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda5;

    invoke-direct {v2, v8}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda5;-><init>(Lcom/freebuff/screenagent/ChatPanel$Listener;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 242
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 243
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    invoke-virtual {v9, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    const-string v1, "\u2191"

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v7, v1, v2, v14, v10}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    .line 246
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 247
    iget-object v8, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    const v2, -0x83a301

    const v3, -0x9bb618

    const/high16 v4, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 248
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setClickable(Z)V

    .line 249
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    const-string v2, "Send message"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 250
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    new-instance v2, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda6;-><init>(Lcom/freebuff/screenagent/ChatPanel;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7, v12}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v7, v12}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 252
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 253
    iget-object v2, v0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    invoke-virtual {v9, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    iget-object v1, v0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSendState()V

    .line 257
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSubtitle()V

    .line 258
    return-void
.end method

.method static synthetic access$000(Lcom/freebuff/screenagent/ChatPanel;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSendState()V

    return-void
.end method

.method private addViewBeforeTyping(Landroid/view/View;)V
    .locals 2

    invoke-static {p1}, Lcom/freebuff/screenagent/Extras;->decorateMessage(Landroid/view/View;)V

    .line 281
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    if-ne v0, v1, :cond_0

    .line 282
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 283
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 284
    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    :goto_0
    invoke-virtual {p0}, Lcom/freebuff/screenagent/ChatPanel;->scrollToBottom()V

    .line 288
    return-void
.end method

.method private bubbleBackground(IFFFF)Landroid/graphics/drawable/GradientDrawable;
    .locals 6

    .line 269
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 270
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 271
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    .line 272
    invoke-static {p1, p2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p1

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v1, p2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p2

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    .line 273
    invoke-static {v1, p3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    iget-object v2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v2, p3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p3

    iget-object v2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    .line 274
    invoke-static {v2, p4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    iget-object v3, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v3, p4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p4

    iget-object v3, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    .line 275
    invoke-static {v3, p5}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    iget-object v4, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v4, p5}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p5

    const/16 v4, 0x8

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput p1, v4, v5

    const/4 p1, 0x1

    aput p2, v4, p1

    const/4 p1, 0x2

    aput v1, v4, p1

    const/4 p1, 0x3

    aput p3, v4, p1

    const/4 p1, 0x4

    aput v2, v4, p1

    const/4 p1, 0x5

    aput p4, v4, p1

    const/4 p1, 0x6

    aput v3, v4, p1

    const/4 p1, 0x7

    aput p5, v4, p1

    .line 271
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 277
    return-object v0
.end method

.method private buildChip(Lcom/freebuff/screenagent/Selection;)Landroid/view/View;
    .locals 16

    .line 484
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 485
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 486
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 487
    iget-object v4, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const v5, -0xd3c5a1

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, -0xe4dabe

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v4, v7, v8, v5, v6}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 488
    iget-object v4, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v4, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v7, v8}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v7

    iget-object v9, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v9, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v2, v4, v5, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 489
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 490
    iget-object v7, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v7, v9}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 491
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 494
    iget-object v7, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const v10, -0xdacdab

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v7, v10, v11}, Lcom/freebuff/screenagent/Ui;->roundRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 495
    const/4 v7, 0x1

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 496
    iget-object v10, v1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    const/16 v12, 0x11

    const v13, -0x645737

    const/high16 v14, 0x42180000    # 38.0f

    if-eqz v10, :cond_0

    .line 497
    new-instance v10, Landroid/widget/ImageView;

    iget-object v15, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v10, v15}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 498
    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 499
    iget-object v15, v1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v15}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 500
    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v6, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v5, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v15, v6, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    goto :goto_1

    .line 502
    :cond_0
    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    iget-object v6, v1, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    if-eqz v6, :cond_1

    iget-object v6, v1, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    const-string v10, "region"

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "\u25a2"

    goto :goto_0

    :cond_1
    const-string v6, "\u2726"

    :goto_0
    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v5, v6, v10, v13, v7}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 503
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 504
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v10, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v10, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v10

    iget-object v15, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v15, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v6, v10, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    :goto_1
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    iget-object v10, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v10, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v5, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 508
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 509
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 510
    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v5, v9}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    iget-object v6, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v8}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v5, v3, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 511
    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    iget-object v6, v1, Lcom/freebuff/screenagent/Selection;->title:Ljava/lang/String;

    if-nez v6, :cond_2

    const-string v6, "Selection"

    goto :goto_2

    :cond_2
    iget-object v6, v1, Lcom/freebuff/screenagent/Selection;->title:Ljava/lang/String;

    :goto_2
    const/16 v8, 0x1e

    invoke-static {v6, v8}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41400000    # 12.0f

    const v9, -0xd0a01

    invoke-static {v5, v6, v8, v9, v7}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 512
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 513
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 514
    iget-object v6, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v8, 0x43000000    # 128.0f

    invoke-static {v6, v8}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 515
    const-string v6, "element"

    iget-object v9, v1, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "Element"

    goto :goto_3

    :cond_3
    const-string v6, "screenshot"

    iget-object v9, v1, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const-string v6, "Screenshot"

    goto :goto_3

    :cond_4
    const-string v6, "Region"

    .line 516
    :goto_3
    iget-object v9, v1, Lcom/freebuff/screenagent/Selection;->app:Ljava/lang/String;

    if-eqz v9, :cond_6

    iget-object v9, v1, Lcom/freebuff/screenagent/Selection;->app:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_4

    :cond_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " \u00b7 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, v1, Lcom/freebuff/screenagent/Selection;->app:Ljava/lang/String;

    invoke-static {v10}, Lcom/freebuff/screenagent/ChatPanel;->shortAppName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_5

    :cond_6
    :goto_4
    const-string v9, ""

    .line 517
    :goto_5
    iget-object v10, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6, v11, v13, v3}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 518
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 519
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 520
    iget-object v9, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v9, v8}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 521
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 522
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    iget-object v4, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const-string v5, "\u00d7"

    const/high16 v6, 0x41880000    # 17.0f

    invoke-static {v4, v5, v6, v13, v7}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 526
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 527
    const-string v5, "Remove selection"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 528
    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    iget-object v8, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v8, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v5, v3, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 529
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setClickable(Z)V

    .line 530
    new-instance v3, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/ChatPanel;Lcom/freebuff/screenagent/Selection;)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 533
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v3, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, v0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v6, 0x42080000    # 34.0f

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    return-object v2
.end method

.method static synthetic lambda$new$0(Lcom/freebuff/screenagent/ChatPanel$Listener;Landroid/view/View;)V
    .locals 0

    .line 110
    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/freebuff/screenagent/ChatPanel$Listener;->onToggleLog()V

    .line 111
    :cond_0
    return-void
.end method

.method static synthetic lambda$new$1(Lcom/freebuff/screenagent/ChatPanel$Listener;Landroid/view/View;)V
    .locals 0

    .line 120
    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/freebuff/screenagent/ChatPanel$Listener;->onClose()V

    .line 121
    :cond_0
    return-void
.end method

.method static synthetic lambda$new$2(Lcom/freebuff/screenagent/ChatPanel$Listener;Landroid/view/View;)V
    .locals 0

    .line 171
    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/freebuff/screenagent/ChatPanel$Listener;->onClearLog()V

    .line 172
    :cond_0
    return-void
.end method

.method static synthetic lambda$new$3(Lcom/freebuff/screenagent/ChatPanel$Listener;Landroid/view/View;)V
    .locals 0

    .line 239
    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/freebuff/screenagent/ChatPanel$Listener;->onStop()V

    .line 240
    :cond_0
    return-void
.end method

.method private send()V
    .locals 2

    .line 450
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 451
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 452
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 453
    :cond_2
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    invoke-interface {v1, v0}, Lcom/freebuff/screenagent/ChatPanel$Listener;->onSend(Ljava/lang/String;)V

    .line 454
    :cond_3
    return-void
.end method

.method private static shortAppName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 538
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 539
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 540
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 541
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xe

    if-le v0, v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 542
    :cond_2
    return-object p0
.end method

.method private startTypingAnimator()V
    .locals 3

    .line 386
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->stopTypingAnimator()V

    .line 387
    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    .line 388
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x44c

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 389
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 390
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 391
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda1;-><init>(Lcom/freebuff/screenagent/ChatPanel;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 400
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 401
    return-void

    :array_0
    .array-data 4
        0x0
        0x40400000    # 3.0f
    .end array-data
.end method

.method private stopTypingAnimator()V
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 405
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 406
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingAnimator:Landroid/animation/ValueAnimator;

    .line 408
    :cond_0
    return-void
.end method

.method private updateSendState()V
    .locals 4

    .line 440
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 441
    :goto_0
    iget-boolean v3, p0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    if-nez v3, :cond_1

    if-eqz v0, :cond_1

    move v1, v2

    .line 442
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 443
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 444
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const v1, 0x3ec28f5c    # 0.38f

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 445
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 446
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    if-eqz v1, :cond_3

    const-string v1, "Agent is working\u2026"

    goto :goto_2

    :cond_3
    const-string v1, "Tell the agent what to do\u2026"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 447
    return-void
.end method

.method private updateSubtitle()V
    .locals 4

    .line 427
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ChatPanel;->listening:Z

    if-eqz v0, :cond_0

    .line 428
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    const-string v1, "Listening\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    const v1, -0xb21e30

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 430
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    if-eqz v0, :cond_2

    .line 431
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    iget v1, p0, Lcom/freebuff/screenagent/ChatPanel;->step:I

    if-lez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Agent active \u00b7 Step "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/freebuff/screenagent/ChatPanel;->step:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/freebuff/screenagent/ChatPanel;->maxSteps:I

    if-lez v3, :cond_sub_nomax

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    :cond_sub_nomax
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "Agent active \u00b7 Starting\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 432
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    const/16 v1, -0x47b3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 434
    :cond_2
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    const-string v1, "Ready"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 435
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->subtitleView:Landroid/widget/TextView;

    const v1, -0x645737

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 437
    :goto_1
    return-void
.end method


# virtual methods
.method public addAssistantMessage(Ljava/lang/String;)V
    .locals 7

    .line 309
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 310
    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 311
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 313
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0xd0a01

    invoke-static {v1, p1, v3, v4, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 314
    const/high16 v5, 0x41900000    # 18.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const v2, -0xe4dabe

    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/freebuff/screenagent/ChatPanel;->bubbleBackground(IFFFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 315
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    iget-object v5, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v5, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iget-object v5, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 316
    iget v1, p0, Lcom/freebuff/screenagent/ChatPanel;->maxBubbleWidth:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 317
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 318
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 319
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 320
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 321
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ChatPanel;->addViewBeforeTyping(Landroid/view/View;)V

    .line 323
    return-void
.end method

.method public addErrorMessage(Ljava/lang/String;)V
    .locals 7

    .line 340
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 341
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const/16 v2, -0x3d34

    const/4 v3, 0x0

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v1, p1, v4, v2, v3}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 342
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0xa4d5c5

    const v4, -0xc4e1d6

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v1, v4, v2, v3, v5}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 343
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    iget-object v6, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iget-object v6, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 344
    iget v1, p0, Lcom/freebuff/screenagent/ChatPanel;->maxBubbleWidth:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 345
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {p1, v1, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 346
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 347
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 348
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 349
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ChatPanel;->addViewBeforeTyping(Landroid/view/View;)V

    .line 351
    return-void
.end method

.method public addLogLine(Ljava/lang/String;Z)V
    .locals 5

    .line 355
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 356
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25b8 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_1

    const/16 p2, -0x584c

    goto :goto_0

    :cond_1
    const p2, -0x645737

    :goto_0
    const/4 v2, 0x0

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static {v1, p1, v3, p2, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 357
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 358
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const v1, -0xf1e9d5

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p2, v1, v2}, Lcom/freebuff/screenagent/Ui;->roundRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 359
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {p2, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p2

    iget-object v2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v2, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iget-object v4, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v4, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iget-object v4, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, p2, v2, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 360
    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 361
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 362
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p2, v1}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 363
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 364
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 365
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {p2, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 366
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 367
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ChatPanel;->addViewBeforeTyping(Landroid/view/View;)V

    .line 368
    return-void
.end method

.method public addSystemMessage(Ljava/lang/String;)V
    .locals 7

    .line 326
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 327
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const v2, -0x645737

    const/4 v3, 0x0

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, p1, v4, v2, v3}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 328
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd3c5a1

    const v4, -0xeee5d0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v1, v4, v2, v3, v5}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 329
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    iget-object v6, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iget-object v6, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v6, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p1, v1, v3, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 330
    iget v1, p0, Lcom/freebuff/screenagent/ChatPanel;->maxBubbleWidth:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 331
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {p1, v1, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 332
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 334
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v1, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 335
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ChatPanel;->addViewBeforeTyping(Landroid/view/View;)V

    .line 337
    return-void
.end method

.method public addUserMessage(Ljava/lang/String;)V
    .locals 10

    .line 291
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 294
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v4, 0x42080000    # 34.0f

    invoke-static {v1, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 296
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v1, p1, v5, v2, v4}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 297
    const/high16 v8, 0x40a00000    # 5.0f

    const/high16 v9, 0x41900000    # 18.0f

    const v5, -0xa4b927

    const/high16 v6, 0x41900000    # 18.0f

    const/high16 v7, 0x41900000    # 18.0f

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/freebuff/screenagent/ChatPanel;->bubbleBackground(IFFFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 298
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {v1, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iget-object v5, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {v5, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    iget-object v7, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    iget-object v7, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    invoke-static {v7, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p1, v1, v5, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 299
    iget v1, p0, Lcom/freebuff/screenagent/ChatPanel;->maxBubbleWidth:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 300
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v1, v4}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 301
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 302
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 303
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 304
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ChatPanel;->addViewBeforeTyping(Landroid/view/View;)V

    .line 306
    return-void
.end method

.method public clearInput()V
    .locals 2

    .line 457
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 458
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSendState()V

    .line 459
    return-void
.end method

.method public focusInput()V
    .locals 2

    .line 466
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 467
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-static {v0}, Lcom/freebuff/screenagent/Ui;->showKeyboard(Landroid/view/View;)V

    .line 469
    return-void
.end method

.method public getInputText()Ljava/lang/String;
    .locals 1

    .line 462
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->root:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public isLogVisible()Z
    .locals 1

    .line 546
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ChatPanel;->logVisible:Z

    return v0
.end method

.method synthetic lambda$buildChip$6$com-freebuff-screenagent-ChatPanel(Lcom/freebuff/screenagent/Selection;Landroid/view/View;)V
    .locals 0

    .line 531
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    iget-object p1, p1, Lcom/freebuff/screenagent/Selection;->id:Ljava/lang/String;

    invoke-interface {p2, p1}, Lcom/freebuff/screenagent/ChatPanel$Listener;->onRemoveSelection(Ljava/lang/String;)V

    .line 532
    :cond_0
    return-void
.end method

.method synthetic lambda$new$4$com-freebuff-screenagent-ChatPanel(Landroid/view/View;)V
    .locals 0

    .line 250
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->send()V

    return-void
.end method

.method synthetic lambda$scrollToBottom$7$com-freebuff-screenagent-ChatPanel()V
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$startTypingAnimator$5$com-freebuff-screenagent-ChatPanel(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 392
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    float-to-int p1, p1

    const/4 v0, 0x3

    rem-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1

    .line 393
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 394
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 395
    if-ge v2, p1, :cond_0

    const-string v3, "\u25cf"

    goto :goto_1

    :cond_0
    const-string v3, "\u25cb"

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 396
    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 398
    :cond_2
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->typingText:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->typingLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    return-void
.end method

.method public scrollToBottom()V
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/ChatPanel$$ExternalSyntheticLambda7;-><init>(Lcom/freebuff/screenagent/ChatPanel;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 571
    return-void
.end method

.method public setBusy(ZII)V
    .locals 2

    .line 411
    iput-boolean p1, p0, Lcom/freebuff/screenagent/ChatPanel;->busy:Z

    .line 412
    if-lez p3, :cond_0

    iput p3, p0, Lcom/freebuff/screenagent/ChatPanel;->maxSteps:I

    .line 413
    :cond_0
    iput p2, p0, Lcom/freebuff/screenagent/ChatPanel;->step:I

    .line 414
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->stopButton:Landroid/widget/TextView;

    const/4 p3, 0x0

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    move v1, p3

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 415
    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->sendButton:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    move p3, v0

    :cond_2
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 416
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSubtitle()V

    .line 417
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSendState()V

    .line 418
    return-void
.end method

.method public setListener(Lcom/freebuff/screenagent/ChatPanel$Listener;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->listener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    .line 266
    return-void
.end method

.method public setListening(Z)V
    .locals 1

    .line 421
    iput-boolean p1, p0, Lcom/freebuff/screenagent/ChatPanel;->listening:Z

    .line 422
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->listeningDot:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 423
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->updateSubtitle()V

    .line 424
    return-void
.end method

.method public copyLog()V
    .locals 4

    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    const-string v1, ""

    if-nez v0, :copy_have_text

    move-object v0, v1

    goto :copy_clip

    :copy_have_text
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :copy_have_text_ok

    move-object v0, v1

    goto :copy_clip

    :copy_have_text_ok
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :copy_clip
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const-string v2, "clipboard"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :copy_toast

    const-string v2, "Screen Agent log"

    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :copy_toast
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->ctx:Landroid/content/Context;

    const-string v2, "Log copied"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public setLogText(Ljava/lang/String;)V
    .locals 1

    .line 566
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ChatPanel;->logVisible:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    :cond_1
    return-void
.end method

.method public setSelections(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/freebuff/screenagent/Selection;",
            ">;)V"
        }
    .end annotation

    .line 472
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 473
    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 477
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 478
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/freebuff/screenagent/Selection;

    .line 479
    iget-object v1, p0, Lcom/freebuff/screenagent/ChatPanel;->chipsRow:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ChatPanel;->buildChip(Lcom/freebuff/screenagent/Selection;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 480
    goto :goto_0

    .line 481
    :cond_1
    return-void

    .line 474
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 475
    return-void
.end method

.method public showLog(ZLjava/lang/String;)V
    .locals 2

    .line 550
    iput-boolean p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logVisible:Z

    .line 551
    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 552
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logText:Landroid/widget/TextView;

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 553
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 554
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 555
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 556
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    const-string p2, "Chat"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 558
    :cond_1
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 559
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 560
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->logToggle:Landroid/widget/TextView;

    const-string p2, "Log"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    invoke-virtual {p0}, Lcom/freebuff/screenagent/ChatPanel;->scrollToBottom()V

    .line 563
    :goto_0
    return-void
.end method

.method public showTyping(ZLjava/lang/String;)V
    .locals 3

    .line 371
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->typingLabel:Ljava/lang/String;

    .line 372
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typing:Z

    if-ne p1, v0, :cond_1

    if-eqz p1, :cond_1

    if-nez p2, :cond_1

    return-void

    .line 373
    :cond_1
    iput-boolean p1, p0, Lcom/freebuff/screenagent/ChatPanel;->typing:Z

    .line 374
    if-eqz p1, :cond_3

    .line 375
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->typingText:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u25cf  "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/freebuff/screenagent/ChatPanel;->typingLabel:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\u2026"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 377
    :cond_2
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->startTypingAnimator()V

    .line 378
    invoke-virtual {p0}, Lcom/freebuff/screenagent/ChatPanel;->scrollToBottom()V

    goto :goto_0

    .line 380
    :cond_3
    invoke-direct {p0}, Lcom/freebuff/screenagent/ChatPanel;->stopTypingAnimator()V

    .line 381
    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    if-ne p1, p2, :cond_4

    iget-object p1, p0, Lcom/freebuff/screenagent/ChatPanel;->messagesBox:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/freebuff/screenagent/ChatPanel;->typingRow:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 383
    :cond_4
    :goto_0
    return-void
.end method
