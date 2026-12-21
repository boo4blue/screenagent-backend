.class public Lcom/freebuff/screenagent/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field public static final ACTION_REQUEST_CAPTURE:Ljava/lang/String; = "com.freebuff.screenagent.action.REQUEST_CAPTURE"

.field private static final REQ_CAPTURE:I = 0x1f5

.field private static final REQ_NOTIFICATIONS:I = 0x1f6


# instance fields
.field private appsInput:Landroid/widget/EditText;

.field private requestCaptureOnResume:Z

.field private startButton:Landroid/widget/TextView;

.field private statusAccessibility:Landroid/widget/TextView;

.field private statusCapture:Landroid/widget/TextView;

.field private statusOverlay:Landroid/widget/TextView;

.field private testStatus:Landroid/widget/TextView;

.field private tokenInput:Landroid/widget/EditText;

.field private urlInput:Landroid/widget/EditText;


# direct methods
.method public static synthetic $r8$lambda$fxqUKWEGVgVpGOTBpab4l9AP56M(Lcom/freebuff/screenagent/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->requestCaptureFlow()V

    return-void
.end method

.method public static synthetic $r8$lambda$ykLwTQ9ZgO5Jlet-2ZXRfdwhLZc(Lcom/freebuff/screenagent/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->refreshStatus()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/MainActivity;->requestCaptureOnResume:Z

    return-void
.end method

.method private addInput(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/EditText;
    .locals 5

    .line 302
    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x382d12

    const/4 v2, 0x1

    invoke-static {p0, p2, v0, v1, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 303
    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p2, v4, v1, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 304
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 307
    const/4 v1, 0x2

    invoke-virtual {p2, v1, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 308
    const v1, -0xd0a01

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 309
    const v1, -0x8e7e58

    invoke-virtual {p2, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 310
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 311
    invoke-virtual {p2, p4}, Landroid/widget/EditText;->setInputType(I)V

    .line 312
    const p3, -0xd3c5a1

    const/high16 p4, 0x3f800000    # 1.0f

    const v1, -0xe4dabe

    invoke-static {p0, v1, v0, p3, p4}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 313
    const/high16 p3, 0x41500000    # 13.0f

    invoke-static {p0, p3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p4

    const/high16 v0, 0x41300000    # 11.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, p3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2, p4, v1, p3, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 314
    const/high16 p3, 0x42380000    # 46.0f

    invoke-static {p0, p3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setMinHeight(I)V

    .line 315
    if-eqz p5, :cond_0

    .line 316
    invoke-virtual {p2, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 317
    const/4 p3, 0x3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 318
    const/4 p3, 0x6

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setImeOptions(I)V

    goto :goto_0

    .line 320
    :cond_0
    invoke-virtual {p2, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 321
    const/4 p3, 0x5

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 323
    :goto_0
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 p5, -0x2

    invoke-direct {p3, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    return-object p2
.end method

.method private askNotificationPermission()V
    .locals 2

    .line 81
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 82
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x1f6

    invoke-virtual {p0, v0, v1}, Lcom/freebuff/screenagent/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 85
    :cond_0
    return-void
.end method

.method private buildUi()Landroid/view/View;
    .locals 21

    .line 92
    move-object/from16 v7, p0

    new-instance v8, Landroid/widget/ScrollView;

    invoke-direct {v8, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 93
    const v0, -0xf4efe0

    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 94
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 95
    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 97
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 98
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 99
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-static {v7, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v10, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 100
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v1, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 107
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 108
    new-instance v3, Lcom/freebuff/screenagent/FloatingButtonView;

    invoke-direct {v3, v7}, Lcom/freebuff/screenagent/FloatingButtonView;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v3, v9}, Lcom/freebuff/screenagent/FloatingButtonView;->setClickable(Z)V

    .line 110
    invoke-virtual {v3, v9}, Lcom/freebuff/screenagent/FloatingButtonView;->setFocusable(Z)V

    .line 111
    const/4 v13, 0x2

    invoke-virtual {v3, v13}, Lcom/freebuff/screenagent/FloatingButtonView;->setImportantForAccessibility(I)V

    .line 112
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x428c0000    # 70.0f

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v4, v6, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v7, v14}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3, v9, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 118
    const/high16 v3, 0x41e00000    # 28.0f

    const v4, -0xd0a01

    const-string v5, "Screen Agent"

    invoke-static {v7, v5, v3, v4, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 119
    const-string v4, "A floating AI assistant for your Android screen."

    const/high16 v5, 0x41580000    # 13.5f

    const v15, -0x645737

    invoke-static {v7, v4, v5, v15, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 120
    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v7, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v9, v5, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 121
    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v7, v6}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v5

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5, v15}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 122
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    const v1, -0xb21e30

    const-string v2, "Tap the round button for the menu  \u00b7  Hold it for chat"

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v7, v2, v5, v1, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 128
    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v7, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 129
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->card()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 133
    const-string v0, "Setup"

    invoke-direct {v7, v0}, Lcom/freebuff/screenagent/MainActivity;->sectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v0, "Allow these three permissions. Each has one clear purpose. You can turn any of them off in Android Settings."

    invoke-direct {v7, v0}, Lcom/freebuff/screenagent/MainActivity;->sectionSub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->statusBadge()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->statusOverlay:Landroid/widget/TextView;

    .line 137
    iget-object v2, v7, Lcom/freebuff/screenagent/MainActivity;->statusOverlay:Landroid/widget/TextView;

    new-instance v1, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-string v16, "1"

    const-string v17, "Display over other apps"

    const-string v18, "Shows the round button, menu, and chat above other apps. Without it, the button cannot appear."

    const-string v19, "Allow overlay"

    move-object/from16 v0, p0

    move-object/from16 v20, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v2

    move-object/from16 v2, v17

    move-object v14, v3

    move-object/from16 v3, v18

    move-object/from16 v4, v16

    move-object/from16 v5, v19

    move v15, v6

    move-object/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/freebuff/screenagent/MainActivity;->permissionBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 145
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->statusBadge()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->statusAccessibility:Landroid/widget/TextView;

    .line 146
    iget-object v4, v7, Lcom/freebuff/screenagent/MainActivity;->statusAccessibility:Landroid/widget/TextView;

    new-instance v6, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v6, v7}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-string v1, "2"

    const-string v2, "Accessibility service"

    const-string v3, "Lets the agent read the screen and perform taps, typing, drags, swipes, pinches, and scrolls. Password and secret fields are hidden from the agent."

    const-string v5, "Open accessibility settings"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/freebuff/screenagent/MainActivity;->permissionBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->statusBadge()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->statusCapture:Landroid/widget/TextView;

    .line 155
    iget-object v4, v7, Lcom/freebuff/screenagent/MainActivity;->statusCapture:Landroid/widget/TextView;

    new-instance v6, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6, v7}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-string v1, "3"

    const-string v2, "Screen capture"

    const-string v3, "Lets the agent take screenshots for vision and thumbnails. Android asks for your consent in this session. Frames are sent only to your server during a task and are not saved on the phone."

    const-string v5, "Allow screen capture"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/freebuff/screenagent/MainActivity;->permissionBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 163
    const/4 v4, -0x1

    const/high16 v5, 0x41800000    # 16.0f

    const-string v1, "Start floating button"

    const v2, -0x83a301

    const v3, -0x9bb618

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    .line 164
    iget-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v13, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 165
    iget-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v7, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v7, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 166
    iget-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    new-instance v1, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 168
    invoke-static {v7, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 169
    iget-object v1, v7, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    invoke-virtual {v14, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    const-string v0, "Start the button first, then allow screen capture. The status card in the notification shade keeps the service alive."

    const/high16 v11, 0x41380000    # 11.5f

    const v13, -0x8e7e58

    invoke-static {v7, v0, v11, v13, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 172
    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 173
    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 174
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->card()Landroid/widget/LinearLayout;

    move-result-object v14

    .line 179
    const-string v0, "Connection & scope"

    invoke-direct {v7, v0}, Lcom/freebuff/screenagent/MainActivity;->sectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    const-string v0, "The AI key stays on your server. This app only stores the server URL and an optional shared token."

    invoke-direct {v7, v0}, Lcom/freebuff/screenagent/MainActivity;->sectionSub(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 182
    const/16 v4, 0x11

    const/4 v5, 0x0

    const-string v2, "Server URL"

    const-string v3, "https://your-server.example or http://10.0.2.2:3000"

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-direct/range {v0 .. v5}, Lcom/freebuff/screenagent/MainActivity;->addInput(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->urlInput:Landroid/widget/EditText;

    .line 183
    const-string v0, "Use a server you host with the included API. Emulator: http://10.0.2.2:3000. Phone on the same Wi-Fi: http://YOUR-PC-IP:3000. No server is pre-filled."

    invoke-static {v7, v0, v11, v13, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 184
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v9, v2, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 185
    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 186
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    const/16 v4, 0x81

    const-string v2, "API token (optional)"

    const-string v3, "Same value as API_TOKEN on the server"

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-direct/range {v0 .. v5}, Lcom/freebuff/screenagent/MainActivity;->addInput(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->tokenInput:Landroid/widget/EditText;

    .line 188
    const v4, 0x20001

    const/4 v5, 0x1

    const-string v2, "Allowed apps (optional)"

    const-string v3, "Leave empty for all apps. Example: com.android.chrome, com.google.android.youtube"

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/freebuff/screenagent/MainActivity;->addInput(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IZ)Landroid/widget/EditText;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->appsInput:Landroid/widget/EditText;

    .line 190
    const-string v0, "Use exact Android package names, separated by commas. When set, the agent refuses to see or act outside these apps."

    invoke-static {v7, v0, v11, v13, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 191
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 193
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 196
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v7, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v5, v9, v0, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 198
    const v4, -0xd0a01

    const/high16 v17, 0x41600000    # 14.0f

    const-string v1, "Save"

    const v2, -0xdacdab

    const v3, -0xcbbc96

    move-object/from16 v0, p0

    move-object v6, v5

    move/from16 v5, v17

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    .line 199
    new-instance v1, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    const/4 v4, -0x1

    const/high16 v5, 0x41600000    # 14.0f

    const-string v1, "Save & test"

    const v2, -0x83a301

    const v3, -0x9bb618

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    .line 202
    new-instance v1, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, v7}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v9, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 206
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 207
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    const-string v0, "Not tested yet."

    const v1, -0x645737

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v7, v0, v2, v1, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    .line 211
    iget-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 212
    iget-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    invoke-static {v7, v15}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 213
    iget-object v0, v7, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, v7}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    const-string v1, "Auto-approve risky actions (no confirm dialog)"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -854529

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v7}, Lcom/freebuff/screenagent/Settings;->autoApprove(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v1, Lcom/freebuff/screenagent/AutoApproveListener;

    invoke-direct {v1}, Lcom/freebuff/screenagent/AutoApproveListener;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v7, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v14, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, p0

    invoke-static {v0, v14}, Lcom/freebuff/screenagent/Extras;->addSettings(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 214
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v10, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 218
    const-string v1, "What the agent will and will not do"

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->sectionTitle(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    const-string v1, "Confirm dialog before payment, deletion, account changes, and form submission."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    const-string v1, "No confirm dialog for sending a chat message or email."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    const-string v1, "Password fields are [REDACTED], covered with black boxes in screenshots, and typing into them is blocked."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    const-string v1, "A Stop button and a status card stay visible while the agent works. The floating button turns red and stops the task when tapped."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    const-string v1, "Every action is written to a local log. Open the chat panel and tap \u201cLog\u201d to read or clear it."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 224
    const-string v1, "Tasks run until the agent finishes, you tap Stop, or the server time limit is reached. Waiting does not count as a step. Model timeout and rate limits apply too."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    const-string v1, "Screenshots and screen text are sent to your server only while a task runs. The server does not save them."

    invoke-direct {v7, v1}, Lcom/freebuff/screenagent/MainActivity;->safetyLine(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    invoke-direct/range {p0 .. p0}, Lcom/freebuff/screenagent/MainActivity;->cardParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    const-string v0, "Screen Agent \u00b7 debug build \u00b7 Android 8.0+"

    invoke-static {v7, v0, v11, v13, v9}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 229
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 230
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {v7, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 231
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    return-object v8
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 5

    .line 237
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 240
    const v1, -0xd3c5a1

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, -0xede5d0

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {p0, v3, v4, v1, v2}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 241
    return-object v0
.end method

.method private cardParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 245
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 246
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 247
    return-object v0
.end method

.method private isAccessibilityServiceEnabled()Z
    .locals 5

    .line 386
    const-string v0, "accessibility"

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 387
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 388
    :cond_0
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityManager;->getEnabledAccessibilityServiceList(I)Ljava/util/List;

    move-result-object v0

    .line 389
    if-nez v0, :cond_1

    return v1

    .line 390
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/accessibilityservice/AccessibilityServiceInfo;

    .line 391
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-nez v3, :cond_3

    goto :goto_0

    .line 392
    :cond_3
    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 393
    invoke-virtual {v2}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 394
    invoke-virtual {p0}, Lcom/freebuff/screenagent/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-eqz v2, :cond_4

    const-string v3, "AgentAccessibilityService"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v0, 0x1

    return v0

    .line 395
    :cond_4
    goto :goto_0

    .line 396
    :cond_5
    invoke-virtual {p0}, Lcom/freebuff/screenagent/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "enabled_accessibility_services"

    invoke-static {v0, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :acc_false

    const-string v2, "com.freebuff.screenagent/com.freebuff.screenagent.AgentAccessibilityService"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :acc_true

    const-string v2, "com.freebuff.screenagent/.AgentAccessibilityService"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :acc_true

    :acc_false
    const/4 v1, 0x0

    return v1

    :acc_true
    const/4 v1, 0x1

    return v1
.end method

.method private loadSettingsIntoFields()V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->urlInput:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->serverUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 340
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->tokenInput:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->apiToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 341
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->appsInput:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->allowedAppsRaw(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 342
    return-void
.end method

.method private openAccessibilitySettings()V
    .locals 3

    .line 419
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 420
    const-string v1, "Find Screen Agent and turn the service on."

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 423
    goto :goto_0

    .line 421
    :catchall_0
    move-exception v1

    .line 422
    const-string v1, "Open Android Settings > Accessibility and turn on Screen Agent."

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 424
    :goto_0
    return-void
.end method

.method private openOverlaySettings()V
    .locals 5

    .line 405
    const-string v0, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    const/4 v1, 0x1

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/freebuff/screenagent/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 406
    invoke-virtual {p0, v2}, Lcom/freebuff/screenagent/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 407
    const-string v2, "Turn on \u201cAllow display over other apps\u201d, then come back."

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 414
    goto :goto_0

    .line 408
    :catchall_0
    move-exception v2

    .line 410
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/freebuff/screenagent/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 413
    goto :goto_0

    .line 411
    :catchall_1
    move-exception v0

    .line 412
    const-string v0, "Open Android Settings and allow display over other apps."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 415
    :goto_0
    return-void
.end method

.method private permissionBlock(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 10

    .line 270
    move-object v6, p0

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 271
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 272
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v7, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 274
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 275
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 276
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 277
    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x3a4401

    move-object v5, p1

    invoke-static {p0, p1, v3, v4, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 278
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 279
    const v4, -0xd5dca8

    invoke-static {p0, v4}, Lcom/freebuff/screenagent/Ui;->oval(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 280
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {p0, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0xd0a01

    move-object v5, p2

    invoke-static {p0, p2, v3, v4, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 282
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 283
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 284
    move-object v0, p4

    invoke-virtual {v1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    const v0, -0x645737

    const/high16 v9, 0x41480000    # 12.5f

    move-object v1, p3

    invoke-static {p0, p3, v9, v0, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 288
    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 289
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 290
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    const v4, -0xd0a01

    const/high16 v5, 0x41400000    # 12.0f

    const v2, -0xe4dabe

    const v3, -0xdacdab

    move-object v0, p0

    move-object v1, p5

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    .line 293
    const/4 v1, 0x2

    invoke-virtual {v0, v1, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 294
    move-object/from16 v1, p6

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 296
    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 297
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    return-object v7
.end method

.method private refreshStatus()V
    .locals 2

    .line 364
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    .line 365
    iget-object v1, p0, Lcom/freebuff/screenagent/MainActivity;->statusOverlay:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lcom/freebuff/screenagent/MainActivity;->setBadge(Landroid/widget/TextView;Z)V

    .line 367
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->isAccessibilityServiceEnabled()Z

    move-result v0

    .line 368
    iget-object v1, p0, Lcom/freebuff/screenagent/MainActivity;->statusAccessibility:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lcom/freebuff/screenagent/MainActivity;->setBadge(Landroid/widget/TextView;Z)V

    .line 370
    invoke-static {}, Lcom/freebuff/screenagent/OverlayService;->isCaptureActive()Z

    move-result v0

    .line 371
    iget-object v1, p0, Lcom/freebuff/screenagent/MainActivity;->statusCapture:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0}, Lcom/freebuff/screenagent/MainActivity;->setBadge(Landroid/widget/TextView;Z)V

    .line 373
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 374
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->startButton:Landroid/widget/TextView;

    invoke-static {}, Lcom/freebuff/screenagent/OverlayService;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Floating button is running \u00b7 Tap to refresh"

    goto :goto_0

    :cond_0
    const-string v1, "Start floating button"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    :cond_1
    return-void
.end method

.method private requestCaptureFlow()V
    .locals 3

    .line 452
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 453
    const-string v0, "Allow \u201cDisplay over other apps\u201d before screen capture."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 454
    return-void

    .line 456
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->saveSettings(Z)Z

    .line 457
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->startOverlayService()V

    .line 458
    const-string v0, "media_projection"

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    .line 459
    if-nez v0, :cond_1

    .line 460
    const-string v0, "Screen capture is not available on this device."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 461
    return-void

    .line 464
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v0

    const/16 v2, 0x1f5

    invoke-virtual {p0, v0, v2}, Lcom/freebuff/screenagent/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 467
    goto :goto_0

    .line 465
    :catchall_0
    move-exception v0

    .line 466
    const-string v0, "Could not open the screen capture dialog."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 468
    :goto_0
    return-void
.end method

.method private safetyLine(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u2713  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0x645737

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 329
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v2, v0, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 330
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 331
    return-object p1
.end method

.method private saveSettings(Z)Z
    .locals 5

    .line 345
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->urlInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->urlInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 346
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    const-string v2, "http://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "https://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 347
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const-string v1, "Server URL must start with http:// or https://"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 348
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const v2, -0x9b84

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 349
    if-eqz p1, :cond_1

    invoke-static {p0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 350
    :cond_1
    return v3

    .line 352
    :cond_2
    iget-object v2, p0, Lcom/freebuff/screenagent/MainActivity;->tokenInput:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    if-nez v2, :cond_3

    move-object v2, v1

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lcom/freebuff/screenagent/MainActivity;->tokenInput:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 353
    :goto_1
    iget-object v4, p0, Lcom/freebuff/screenagent/MainActivity;->appsInput:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    if-nez v4, :cond_4

    goto :goto_2

    :cond_4
    iget-object v1, p0, Lcom/freebuff/screenagent/MainActivity;->appsInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 354
    :goto_2
    invoke-static {p0, v0, v2, v1}, Lcom/freebuff/screenagent/Settings;->save(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    if-eqz p1, :cond_5

    .line 356
    const-string p1, "Settings saved."

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 357
    iget-object p1, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const-string v0, "Saved. Tap \u201cSave & test\u201d to check the connection."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    iget-object p1, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const v0, -0x645737

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 360
    :cond_5
    const/4 p1, 0x1

    return p1
.end method

.method private sectionSub(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 255
    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0x645737

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 256
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 257
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 258
    return-object p1
.end method

.method private sectionTitle(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 251
    const v0, -0xd0a01

    const/4 v1, 0x1

    const/high16 v2, 0x41980000    # 19.0f

    invoke-static {p0, p1, v2, v0, v1}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method private setBadge(Landroid/widget/TextView;Z)V
    .locals 1

    .line 379
    if-nez p1, :cond_0

    return-void

    .line 380
    :cond_0
    if-eqz p2, :cond_1

    const-string v0, "On"

    goto :goto_0

    :cond_1
    const-string v0, "Off"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 381
    if-eqz p2, :cond_2

    const v0, -0xb82860

    goto :goto_1

    :cond_2
    const v0, -0x9b84

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 382
    if-eqz p2, :cond_3

    const p2, -0xebc7d1

    goto :goto_2

    :cond_3
    const p2, -0xc4e1d6

    :goto_2
    const/high16 v0, 0x41100000    # 9.0f

    invoke-static {p0, p2, v0}, Lcom/freebuff/screenagent/Ui;->roundRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 383
    return-void
.end method

.method private startFloatingButton()V
    .locals 4

    .line 433
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 434
    const-string v0, "Allow \u201cDisplay over other apps\u201d first."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 435
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->openOverlaySettings()V

    .line 436
    return-void

    .line 438
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->saveSettings(Z)Z

    .line 439
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->startOverlayService()V

    .line 440
    const-string v1, "Starting the floating button\u2026"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 441
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 449
    return-void
.end method

.method private startOverlayService()V
    .locals 2

    .line 427
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/freebuff/screenagent/OverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.freebuff.screenagent.action.START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 428
    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 430
    return-void
.end method

.method private statusBadge()Landroid/widget/TextView;
    .locals 5

    .line 262
    const v0, -0x9b84

    const/4 v1, 0x1

    const-string v2, "Off"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {p0, v2, v3, v0, v1}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 263
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 264
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 265
    const v1, -0xc4e1d6

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v1, v2}, Lcom/freebuff/screenagent/Ui;->roundRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 266
    return-object v0
.end method

.method private testServer()V
    .locals 5

    .line 490
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->serverUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 491
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->apiToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 492
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 493
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const-string v1, "Enter your server URL first, then tap \u201cSave & test\u201d."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 494
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const v1, -0x9b84

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 495
    return-void

    .line 497
    :cond_0
    iget-object v2, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Testing "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 498
    iget-object v2, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    const v3, -0x645737

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 499
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v0, v1}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/freebuff/screenagent/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "screen-agent-health"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 521
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 522
    return-void
.end method


# virtual methods
.method synthetic lambda$buildUi$0$com-freebuff-screenagent-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 143
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->openOverlaySettings()V

    return-void
.end method

.method synthetic lambda$buildUi$1$com-freebuff-screenagent-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 152
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->openAccessibilitySettings()V

    return-void
.end method

.method synthetic lambda$buildUi$2$com-freebuff-screenagent-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 161
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->requestCaptureFlow()V

    return-void
.end method

.method synthetic lambda$buildUi$3$com-freebuff-screenagent-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 166
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->startFloatingButton()V

    return-void
.end method

.method synthetic lambda$buildUi$4$com-freebuff-screenagent-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 199
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->saveSettings(Z)Z

    return-void
.end method

.method synthetic lambda$buildUi$5$com-freebuff-screenagent-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 203
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->saveSettings(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->testServer()V

    .line 204
    :cond_0
    return-void
.end method

.method synthetic lambda$startFloatingButton$6$com-freebuff-screenagent-MainActivity()V
    .locals 2

    .line 442
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->refreshStatus()V

    .line 443
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->isAccessibilityServiceEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 444
    const-string v0, "Next: enable the accessibility service so the agent can act."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 445
    :cond_0
    invoke-static {}, Lcom/freebuff/screenagent/OverlayService;->isCaptureActive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 446
    const-string v0, "Next: allow screen capture so the agent can see."

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 448
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$testServer$7$com-freebuff-screenagent-MainActivity(Ljava/lang/String;Z)V
    .locals 1

    .line 518
    iget-object v0, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 519
    iget-object p1, p0, Lcom/freebuff/screenagent/MainActivity;->testStatus:Landroid/widget/TextView;

    if-eqz p2, :cond_0

    const p2, -0xb82860

    goto :goto_0

    :cond_0
    const p2, -0x9b84

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 520
    return-void
.end method

.method synthetic lambda$testServer$8$com-freebuff-screenagent-MainActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 500
    nop

    .line 503
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/freebuff/screenagent/AgentApiClient;

    invoke-direct {v1}, Lcom/freebuff/screenagent/AgentApiClient;-><init>()V

    invoke-virtual {v1, p1, p2}, Lcom/freebuff/screenagent/AgentApiClient;->health(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 504
    const-string p2, "ok"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 505
    const-string p2, "provider"

    const-string v1, "unknown"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 506
    const-string v1, "providerReady"

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 507
    if-eqz v0, :cond_1

    .line 508
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connected. Provider: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-eqz p1, :cond_0

    const-string p1, " (ready)"

    goto :goto_0

    :cond_0
    const-string p1, " (not configured yet \u2014 check the server .env)"

    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 509
    :cond_1
    const-string p1, "The server replied, but not OK."
    :try_end_0
    .catch Lcom/freebuff/screenagent/AgentApiClient$ApiException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 512
    :catchall_0
    move-exception p1

    .line 513
    const-string p1, "Could not test the server."

    goto :goto_2

    .line 510
    :catch_0
    move-exception p1

    .line 511
    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentApiClient$ApiException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 514
    :goto_1
    nop

    .line 515
    :goto_2
    nop

    .line 516
    nop

    .line 517
    new-instance p2, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0, p1, v0}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/freebuff/screenagent/MainActivity;Ljava/lang/String;Z)V

    invoke-virtual {p0, p2}, Lcom/freebuff/screenagent/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 521
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 472
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 473
    const/16 v0, 0x1f5

    if-eq p1, v0, :cond_0

    return-void

    .line 474
    :cond_0
    const/4 p1, -0x1

    const/4 v0, 0x0

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    .line 475
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/freebuff/screenagent/OverlayService;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 476
    const-string v1, "com.freebuff.screenagent.action.SET_CAPTURE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 477
    const-string v1, "result_code"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 478
    const-string p2, "data"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    .line 479
    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 481
    const-string p1, "Starting screen capture\u2026"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 482
    const p1, 0x1020002

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-wide/16 v0, 0x320

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 483
    goto :goto_0

    .line 484
    :cond_1
    const-string p1, "Screen capture was not allowed."

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 485
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->refreshStatus()V

    .line 487
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-virtual {p0}, Lcom/freebuff/screenagent/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, -0xf4efe0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 51
    invoke-virtual {p0}, Lcom/freebuff/screenagent/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 53
    invoke-virtual {p0}, Lcom/freebuff/screenagent/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.freebuff.screenagent.action.REQUEST_CAPTURE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/freebuff/screenagent/MainActivity;->requestCaptureOnResume:Z

    .line 55
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->setContentView(Landroid/view/View;)V

    .line 56
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->loadSettingsIntoFields()V

    .line 57
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->askNotificationPermission()V

    .line 59
    iget-boolean p1, p0, Lcom/freebuff/screenagent/MainActivity;->requestCaptureOnResume:Z

    if-eqz p1, :cond_1

    .line 60
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/freebuff/screenagent/MainActivity;->requestCaptureOnResume:Z

    .line 61
    const p1, 0x1020002

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 63
    :cond_1
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 68
    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 69
    if-eqz p1, :cond_0

    const-string v0, "com.freebuff.screenagent.action.REQUEST_CAPTURE"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 70
    const p1, 0x1020002

    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/MainActivity;)V

    const-wide/16 v1, 0xfa

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 72
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 76
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 77
    invoke-direct {p0}, Lcom/freebuff/screenagent/MainActivity;->refreshStatus()V

    .line 78
    return-void
.end method
