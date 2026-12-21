.class public final Lcom/freebuff/screenagent/Extras;
.super Ljava/lang/Object;
.source "Extras.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/Extras$Watch;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenAgentExtras"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addSettings(Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 13

    .prologue
    const/4 v6, 0x1

    const v12, -0xd0a01

    const/4 v11, 0x2

    const/4 v10, 0x3

    const/4 v1, 0x0

    .line 57
    invoke-static {p0}, Lcom/freebuff/screenagent/Extras;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 58
    const-string v0, "Mode: Ask (answer only), Task (act), Auto (agent decides)"

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Extras;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    new-instance v3, Landroid/widget/RadioGroup;

    invoke-direct {v3, p0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v3, v1}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 61
    new-array v4, v10, [Ljava/lang/String;

    const-string v0, "ask"

    aput-object v0, v4, v1

    const-string v0, "task"

    aput-object v0, v4, v6

    const-string v0, "auto"

    aput-object v0, v4, v11

    .line 62
    new-array v5, v10, [Ljava/lang/String;

    const-string v0, "Ask"

    aput-object v0, v5, v1

    const-string v0, "Task"

    aput-object v0, v5, v6

    const-string v0, "Auto"

    aput-object v0, v5, v11

    .line 63
    new-array v6, v10, [I

    move v0, v1

    .line 64
    :goto_0
    if-ge v0, v10, :cond_1

    .line 65
    new-instance v7, Landroid/widget/RadioButton;

    invoke-direct {v7, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 66
    aget-object v8, v5, v0

    invoke-virtual {v7, v8}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 67
    invoke-virtual {v7, v12}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 68
    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v8

    aput v8, v6, v0

    .line 69
    aget v8, v6, v0

    invoke-virtual {v7, v8}, Landroid/widget/RadioButton;->setId(I)V

    .line 70
    invoke-virtual {v3, v7}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 71
    aget-object v7, v4, v0

    const-string v8, "mode"

    const-string v9, "task"

    invoke-interface {v2, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    aget v7, v6, v0

    invoke-virtual {v3, v7}, Landroid/widget/RadioGroup;->check(I)V

    .line 64
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 73
    :cond_1
    new-instance v0, Lcom/freebuff/screenagent/Extras$1;

    invoke-direct {v0, v6, v2, v4}, Lcom/freebuff/screenagent/Extras$1;-><init>([ILandroid/content/SharedPreferences;[Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 79
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    const-string v0, "Max task steps (0 = forever, up to 10000)"

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Extras;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    const-string v0, "max_steps"

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v11}, Lcom/freebuff/screenagent/Extras;->field(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    .line 83
    new-instance v3, Lcom/freebuff/screenagent/Extras$2;

    invoke-direct {v3, v2}, Lcom/freebuff/screenagent/Extras$2;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 92
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v0, Landroid/widget/Switch;

    invoke-direct {v0, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 95
    const-string v3, "Auto task amount (the model estimates it)"

    invoke-virtual {v0, v3}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 96
    invoke-virtual {v0, v12}, Landroid/widget/Switch;->setTextColor(I)V

    .line 97
    const-string v3, "auto_amount"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 98
    new-instance v1, Lcom/freebuff/screenagent/Extras$3;

    invoke-direct {v1, v2}, Lcom/freebuff/screenagent/Extras$3;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 103
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    const-string v0, "Default time between taps, seconds (0.01 to 60)"

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Extras;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    const-string v0, "tap_interval_ms"

    const/16 v1, 0xc8

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-double v0, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2002

    invoke-static {p0, v0, v1}, Lcom/freebuff/screenagent/Extras;->field(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v0

    .line 108
    new-instance v1, Lcom/freebuff/screenagent/Extras$4;

    invoke-direct {v1, v2}, Lcom/freebuff/screenagent/Extras$4;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 118
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    return-void
.end method

.method private static copyable(Landroid/widget/TextView;)V
    .locals 1

    .prologue
    .line 161
    new-instance v0, Lcom/freebuff/screenagent/Extras$6;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/Extras$6;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 170
    return-void
.end method

.method public static decorate(Lorg/json/JSONObject;Landroid/content/Context;)V
    .locals 4

    .prologue
    .line 28
    :try_start_0
    invoke-static {p1}, Lcom/freebuff/screenagent/Extras;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 29
    const-string v1, "mode"

    const-string v2, "mode"

    const-string v3, "task"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    const-string v1, "maxSteps"

    const-string v2, "max_steps"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 31
    const-string v1, "autoAmount"

    const-string v2, "auto_amount"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 32
    const-string v1, "tapIntervalMs"

    const-string v2, "tap_interval_ms"

    const/16 v3, 0xc8

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 36
    :goto_0
    return-void

    .line 33
    :catch_0
    move-exception v0

    .line 34
    const-string v1, "ScreenAgentExtras"

    const-string v2, "decorate"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method public static decorateMessage(Landroid/view/View;)V
    .locals 9

    .prologue
    const/16 v8, 0x18

    const/4 v3, 0x1

    const/4 v1, 0x0

    const/16 v7, 0xc

    .line 128
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 129
    check-cast p0, Landroid/widget/TextView;

    invoke-static {p0}, Lcom/freebuff/screenagent/Extras;->copyable(Landroid/widget/TextView;)V

    .line 158
    :cond_0
    :goto_0
    return-void

    .line 132
    :cond_1
    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 133
    check-cast p0, Landroid/widget/LinearLayout;

    .line 134
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ne v0, v3, :cond_0

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 135
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 136
    invoke-static {v0}, Lcom/freebuff/screenagent/Extras;->copyable(Landroid/widget/TextView;)V

    .line 137
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    move v2, v3

    .line 139
    :goto_1
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v1, v5, :cond_3

    invoke-interface {v4, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 140
    :cond_3
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v4, 0x258

    if-gt v1, v4, :cond_4

    if-le v2, v7, :cond_0

    .line 141
    :cond_4
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 142
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 143
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 144
    const-string v2, "Show more"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    const v2, -0x754b01

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 146
    invoke-virtual {v1, v8, v7, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    new-instance v2, Lcom/freebuff/screenagent/Extras$5;

    invoke-direct {v2, v0, v1}, Lcom/freebuff/screenagent/Extras$5;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 157
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0
.end method

.method private static dispatch(Landroid/accessibilityservice/AccessibilityService;Landroid/os/Handler;Landroid/accessibilityservice/GestureDescription;J)Z
    .locals 7

    .prologue
    .line 212
    new-instance v4, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {v4, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 213
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 215
    new-instance v0, Lcom/freebuff/screenagent/Extras$7;

    move-object v1, p0

    move-object v2, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/freebuff/screenagent/Extras$7;-><init>(Landroid/accessibilityservice/AccessibilityService;Landroid/accessibilityservice/GestureDescription;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/CountDownLatch;Landroid/os/Handler;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 230
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, p3, p4, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 234
    :goto_0
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0

    .line 231
    :catch_0
    move-exception v0

    .line 232
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0
.end method

.method private static field(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 2

    .prologue
    .line 48
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 50
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 51
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 52
    const v1, -0xd0a01

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 53
    return-object v0
.end method

.method private static label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 40
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    const v1, -0x3a3420

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 43
    const/16 v1, 0x18

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 44
    return-object v0
.end method

.method public static multiTap(Landroid/accessibilityservice/AccessibilityService;Lcom/freebuff/screenagent/AgentRunner;FFII)Ljava/lang/String;
    .locals 20

    .prologue
    .line 177
    const/16 v2, 0xa

    const v3, 0xea60

    move/from16 v0, p5

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 178
    const/4 v2, 0x1

    const/16 v3, 0x3e8

    move/from16 v0, p4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 179
    const/4 v2, 0x1

    const/16 v3, 0x28

    div-int/lit8 v4, v11, 0x2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 181
    const/4 v2, 0x1

    invoke-static {}, Landroid/accessibilityservice/GestureDescription;->getMaxStrokeCount()I

    move-result v3

    const/16 v4, 0x3e8

    div-int/2addr v4, v11

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 182
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 183
    const/4 v2, 0x0

    move/from16 v0, p2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/4 v4, 0x0

    move/from16 v0, p3

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 184
    new-instance v15, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v15, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 185
    const/4 v6, 0x0

    .line 186
    const/4 v2, 0x0

    .line 187
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move v9, v2

    move v10, v6

    .line 188
    :goto_0
    if-ge v10, v12, :cond_5

    .line 189
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-gez v2, :cond_1

    .line 190
    invoke-virtual/range {p1 .. p1}, Lcom/freebuff/screenagent/AgentRunner;->isStopRequested()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 207
    :goto_2
    return-object v2

    .line 191
    :cond_0
    const-wide/16 v6, 0x50

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    sub-long v16, v4, v16

    move-wide/from16 v0, v16

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    goto :goto_1

    .line 193
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/freebuff/screenagent/AgentRunner;->isStopRequested()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    .line 194
    :cond_2
    sub-int v2, v12, v10

    invoke-static {v14, v2}, Ljava/lang/Math;->min(II)I

    move-result v16

    .line 195
    new-instance v17, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct/range {v17 .. v17}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    .line 196
    const/4 v2, 0x0

    move v8, v2

    :goto_3
    move/from16 v0, v16

    if-ge v8, v0, :cond_3

    .line 197
    new-instance v2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    int-to-long v4, v8

    int-to-long v6, v11

    mul-long/2addr v4, v6

    int-to-long v6, v13

    invoke-direct/range {v2 .. v7}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    .line 196
    add-int/lit8 v2, v8, 0x1

    move v8, v2

    goto :goto_3

    .line 198
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    move/from16 v0, v16

    int-to-long v6, v0

    int-to-long v0, v11

    move-wide/from16 v18, v0

    mul-long v6, v6, v18

    add-long/2addr v4, v6

    .line 199
    invoke-virtual/range {v17 .. v17}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object v2

    move/from16 v0, v16

    int-to-long v6, v0

    int-to-long v0, v11

    move-wide/from16 v18, v0

    mul-long v6, v6, v18

    const-wide/16 v18, 0xbb8

    add-long v6, v6, v18

    move-object/from16 v0, p0

    invoke-static {v0, v15, v2, v6, v7}, Lcom/freebuff/screenagent/Extras;->dispatch(Landroid/accessibilityservice/AccessibilityService;Landroid/os/Handler;Landroid/accessibilityservice/GestureDescription;J)Z

    move-result v2

    if-nez v2, :cond_4

    .line 200
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "!The system cancelled or blocked a gesture after "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " taps."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_2

    .line 201
    :cond_4
    add-int v6, v10, v16

    .line 202
    add-int/lit8 v2, v9, 0x1

    move v9, v2

    move v10, v6

    .line 203
    goto/16 :goto_0

    .line 204
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    if-le v14, v2, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "batched, up to "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " strokes per gesture, "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " gestures"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 206
    const-string v3, "ScreenAgentExtras"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "multiTap "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " x "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ms: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 204
    :cond_6
    const-string v2, "one stroke per gesture, "

    goto :goto_4
.end method

.method public static notice(Lcom/freebuff/screenagent/OverlayService;Lorg/json/JSONObject;)V
    .locals 2

    .prologue
    .line 271
    const-string v0, "notice"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->uiAddLog(Ljava/lang/String;Z)V

    .line 273
    :cond_0
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .prologue
    .line 22
    const-string v0, "screen_agent_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static reportError(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    .prologue
    .line 239
    if-nez p1, :cond_0

    const-string p1, "unknown error"

    :cond_0
    const/16 v0, 0x1f4

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 240
    const-string v1, ""

    const/4 v2, 0x0

    const-string v3, "app_error"

    const-string v4, "App error"

    const-string v5, "app_error"

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->serverUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 242
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->apiToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 243
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/freebuff/screenagent/Extras$8;

    invoke-direct {v3, v0, v1, v6}, Lcom/freebuff/screenagent/Extras$8;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 267
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 268
    return-void
.end method
