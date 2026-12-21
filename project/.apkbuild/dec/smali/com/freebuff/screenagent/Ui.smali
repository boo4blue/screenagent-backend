.class public final Lcom/freebuff/screenagent/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field public static final ACCENT:I = -0xb21e30

.field public static final BG:I = -0xf4efe0

.field public static final BORDER:I = -0xd3c5a1

.field public static final DANGER:I = -0x9b84

.field public static final DANGER_SOFT:I = -0xc4e1d6

.field public static final FAINT:I = -0x8e7e58

.field private static final MAIN:Landroid/os/Handler;

.field public static final MUTED:I = -0x645737

.field public static final PRIMARY:I = -0x83a301

.field public static final PRIMARY_SOFT:I = -0xd5dca8

.field public static final SUCCESS:I = -0xb82860

.field public static final SURFACE:I = -0xede5d0

.field public static final SURFACE_2:I = -0xe4dabe

.field public static final SURFACE_3:I = -0xdacdab

.field public static final TEXT:I = -0xd0a01

.field public static final WARNING:I = -0x47b3

.field public static final WARNING_SOFT:I = -0xc4d1e5


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/freebuff/screenagent/Ui;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static divider(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 110
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 111
    const v1, -0xd3c5a1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 112
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f333333    # 0.7f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p0

    const/4 v2, 0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)F
    .locals 1

    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method public static dpi(Landroid/content/Context;F)I
    .locals 0

    .line 49
    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static hideKeyboard(Landroid/view/View;)V
    .locals 2

    .line 179
    if-nez p0, :cond_0

    return-void

    .line 180
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 181
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 182
    :cond_1
    return-void
.end method

.method static synthetic lambda$toast$0(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 168
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static navBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 147
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 148
    if-eqz v0, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 150
    :try_start_0
    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 151
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    iget p0, v0, Landroid/graphics/Insets;->bottom:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 152
    :catchall_0
    move-exception v0

    .line 156
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 157
    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x42000000    # 32.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p0

    :goto_0
    return p0
.end method

.method public static oval(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 66
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 67
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 68
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 69
    return-object p0
.end method

.method public static pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;
    .locals 10

    .line 99
    const/high16 v0, 0x41500000    # 13.0f

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, p4, v1}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 100
    const/16 p4, 0x11

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setGravity(I)V

    .line 101
    const/high16 p4, 0x42280000    # 42.0f

    invoke-static {p0, p4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p4

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 102
    const/high16 p4, 0x41800000    # 16.0f

    invoke-static {p0, p4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, p4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p4

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p1, v0, v3, p4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 103
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    move v5, p2

    move v6, p3

    move v7, p5

    invoke-static/range {v4 .. v9}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 105
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 106
    return-object p1
.end method

.method public static pressable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;
    .locals 1

    .line 73
    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 74
    const v0, 0x10100a7

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 75
    const p2, 0x101009e

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 76
    const/4 p2, 0x0

    new-array p2, p2, [I

    invoke-virtual {p0, p2, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 77
    return-object p0
.end method

.method public static pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 81
    nop

    .line 83
    invoke-static {p0, p1, p3, p4, p5}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 84
    invoke-static {p0, p2, p3, p4, p5}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    .line 81
    invoke-static {p0, p1, p2}, Lcom/freebuff/screenagent/Ui;->pressable(Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static roundRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 53
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 54
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 55
    invoke-static {p0, p2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 56
    return-object v0
.end method

.method public static roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 60
    invoke-static {p0, p1, p2}, Lcom/freebuff/screenagent/Ui;->roundRect(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 61
    const/4 p2, 0x1

    invoke-static {p0, p4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {p1, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 62
    return-object p1
.end method

.method public static runOnMain(Ljava/lang/Runnable;)V
    .locals 2

    .line 161
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 162
    :cond_0
    sget-object v0, Lcom/freebuff/screenagent/Ui;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    :goto_0
    return-void
.end method

.method public static screenSize(Landroid/content/Context;)[I
    .locals 2

    .line 117
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 118
    if-nez v0, :cond_0

    .line 119
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 121
    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 123
    :cond_0
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p0, v1, :cond_1

    .line 124
    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    .line 125
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0

    .line 127
    :cond_1
    new-instance p0, Landroid/util/DisplayMetrics;

    invoke-direct {p0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 128
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 129
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static showKeyboard(Landroid/view/View;)V
    .locals 2

    .line 172
    if-nez p0, :cond_0

    return-void

    .line 173
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    .line 174
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 175
    if-eqz v0, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 176
    :cond_1
    return-void
.end method

.method public static sleepQuietly(J)V
    .locals 2

    .line 191
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    return-void

    .line 193
    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    goto :goto_0

    .line 194
    :catch_0
    move-exception p0

    .line 195
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 197
    :goto_0
    return-void
.end method

.method public static statusBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 133
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 134
    if-eqz v0, :cond_0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 136
    :try_start_0
    invoke-interface {v0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 137
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    iget p0, v0, Landroid/graphics/Insets;->top:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 138
    :catchall_0
    move-exception v0

    .line 142
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 143
    if-lez v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_1
    const/high16 v0, 0x41c00000    # 24.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p0

    :goto_0
    return p0
.end method

.method public static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 88
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 91
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 92
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 93
    if-eqz p4, :cond_0

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 94
    :cond_0
    return-object v0
.end method

.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 166
    if-nez p0, :cond_0

    return-void

    .line 167
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 168
    new-instance v0, Lcom/freebuff/screenagent/Ui$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/Ui$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/freebuff/screenagent/Ui;->runOnMain(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method

.method public static truncate(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 185
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 186
    :cond_0
    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 187
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p1, p1, -0x1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
