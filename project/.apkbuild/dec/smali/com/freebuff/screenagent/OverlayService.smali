.class public Lcom/freebuff/screenagent/OverlayService;
.super Landroid/app/Service;
.source "OverlayService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;
    }
.end annotation


# static fields
.field public static final ACTION_SET_CAPTURE:Ljava/lang/String; = "com.freebuff.screenagent.action.SET_CAPTURE"

.field public static final ACTION_START:Ljava/lang/String; = "com.freebuff.screenagent.action.START"

.field public static final ACTION_STOP_AGENT:Ljava/lang/String; = "com.freebuff.screenagent.action.STOP_AGENT"

.field public static final ACTION_STOP_SERVICE:Ljava/lang/String; = "com.freebuff.screenagent.action.STOP_SERVICE"

.field private static final CHANNEL_ID:Ljava/lang/String; = "screen_agent_status"

.field public static final EXTRA_DATA:Ljava/lang/String; = "data"

.field public static final EXTRA_RESULT_CODE:Ljava/lang/String; = "result_code"

.field private static final MAX_SELECTIONS:I = 0x4

.field private static final NOTIFICATION_ID:I = 0x412

.field private static final TAG:Ljava/lang/String; = "ScreenAgentOverlay"

.field private static volatile captureActiveStatic:Z

.field private static volatile running:Z


# instance fields
.field private captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

.field private chatBaseHeight:I

.field private chatInsetsInstalled:Z

.field private final chatListener:Lcom/freebuff/screenagent/ChatPanel$Listener;

.field private chatLp:Landroid/view/WindowManager$LayoutParams;

.field private chatPanel:Lcom/freebuff/screenagent/ChatPanel;

.field private chatTopY:I

.field private chatVisible:Z

.field private chatWasOpenBeforeSelection:Z

.field private confirmLp:Landroid/view/WindowManager$LayoutParams;

.field private confirmRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

.field private confirmVisible:Z

.field private volatile destroyed:Z

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private fab:Lcom/freebuff/screenagent/FloatingButtonView;

.field private fabAttached:Z

.field private fabLp:Landroid/view/WindowManager$LayoutParams;

.field private fabSizePx:I

.field private final hiddenOverlays:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;",
            ">;"
        }
    .end annotation
.end field

.field private hudLine:Landroid/widget/TextView;

.field private hudLp:Landroid/view/WindowManager$LayoutParams;

.field private hudPulse:Landroid/animation/ValueAnimator;

.field private hudRoot:Landroid/widget/LinearLayout;

.field private hudStatusDot:Landroid/widget/TextView;

.field private hudTitle:Landroid/widget/TextView;

.field private hudVisible:Z

.field private listeningPulse:Z

.field private final listeningTimeout:Ljava/lang/Runnable;

.field private mainHandler:Landroid/os/Handler;

.field private menuCard:Landroid/widget/LinearLayout;

.field private menuLp:Landroid/view/WindowManager$LayoutParams;

.field private menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

.field private menuVisible:Z

.field private navBarH:I

.field private overlaysHidden:Z

.field private pendingConfirmCallback:Lcom/freebuff/screenagent/ConfirmCard$Callback;

.field private runner:Lcom/freebuff/screenagent/AgentRunner;

.field private screenH:I

.field private screenW:I

.field private selLp:Landroid/view/WindowManager$LayoutParams;

.field private selectSeq:I

.field private selectionBusy:Z

.field private final selectionListener:Lcom/freebuff/screenagent/SelectionView$Listener;

.field private selectionView:Lcom/freebuff/screenagent/SelectionView;

.field private selectionVisible:Z

.field private final selections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/freebuff/screenagent/Selection;",
            ">;"
        }
    .end annotation
.end field

.field private statusBarH:I

.field private wm:Landroid/view/WindowManager;

.field private worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$Lg74yvGhKLBCdtkAPYGx0lJKS-c(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->restoreOverlaysInternal()V

    return-void
.end method

.method public static synthetic $r8$lambda$OrKusKDR_827JKwqpkMWjojNj0I(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->hideOverlaysInternal()V

    return-void
.end method

.method public static synthetic $r8$lambda$doTGY7j0RlDnjqNWIvN8HRAZ7k0(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->positionMenuCard()V

    return-void
.end method

.method public static synthetic $r8$lambda$qdcUl3Etyo-TcrCr9lJGCYYV1EY(Lcom/freebuff/screenagent/OverlayService;Lcom/freebuff/screenagent/ConfirmCard$Decision;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->resolvePendingConfirm(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uRhH1dzyDofghj6iPQXJI3rd3Oo(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->dismissConfirmInternal()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 66
    const/4 v0, 0x0

    sput-boolean v0, Lcom/freebuff/screenagent/OverlayService;->running:Z

    .line 67
    sput-boolean v0, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    .line 82
    const/4 v1, 0x1

    iput v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    .line 83
    iput v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    .line 84
    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    .line 85
    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    .line 86
    const/16 v1, 0xc8

    iput v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    .line 91
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    .line 97
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    .line 102
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    .line 103
    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatBaseHeight:I

    .line 104
    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatTopY:I

    .line 105
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatInsetsInstalled:Z

    .line 110
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudVisible:Z

    .line 119
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    .line 120
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    .line 121
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatWasOpenBeforeSelection:Z

    .line 126
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    .line 134
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    .line 135
    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectSeq:I

    .line 136
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    .line 137
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hiddenOverlays:Ljava/util/List;

    .line 138
    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 140
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda6;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningTimeout:Ljava/lang/Runnable;

    .line 163
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$1;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$1;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatListener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    .line 200
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$2;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$2;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionListener:Lcom/freebuff/screenagent/SelectionView$Listener;

    return-void
.end method

.method static synthetic access$000(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/AgentRunner;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    return-object p0
.end method

.method static synthetic access$100(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/ChatPanel;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/freebuff/screenagent/OverlayService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/freebuff/screenagent/OverlayService;)Landroid/os/Handler;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/freebuff/screenagent/OverlayService;I)I
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->clampFabX(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/freebuff/screenagent/OverlayService;I)I
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->clampFabY(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateFabLayout()V

    return-void
.end method

.method static synthetic access$1500(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->snapFabToNearestEdge()V

    return-void
.end method

.method static synthetic access$200(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->removeSelection(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/freebuff/screenagent/OverlayService;Z)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    return-void
.end method

.method static synthetic access$400(Lcom/freebuff/screenagent/OverlayService;Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->handleElementSelection(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V

    return-void
.end method

.method static synthetic access$500(Lcom/freebuff/screenagent/OverlayService;Landroid/graphics/Rect;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->handleRegionSelection(Landroid/graphics/Rect;)V

    return-void
.end method

.method static synthetic access$600(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->cancelSelectionMode()V

    return-void
.end method

.method static synthetic access$700(Lcom/freebuff/screenagent/OverlayService;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    return p0
.end method

.method static synthetic access$800(Lcom/freebuff/screenagent/OverlayService;)Lcom/freebuff/screenagent/FloatingButtonView;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/freebuff/screenagent/OverlayService;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->openChatForListening()V

    return-void
.end method

.method private addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V
    .locals 2

    .line 1079
    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1080
    :cond_0
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;

    iget v1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-direct {v0, p1, p2, v1}, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;-><init>(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V

    .line 1081
    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1082
    iget v1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/lit8 v1, v1, 0x10

    and-int/lit8 v1, v1, -0x3

    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1084
    :try_start_0
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v1, p1, p2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1087
    goto :goto_0

    .line 1085
    :catchall_0
    move-exception p1

    .line 1086
    const-string p2, "ScreenAgentOverlay"

    const-string v1, "Could not hide an overlay"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1088
    :goto_0
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hiddenOverlays:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1089
    return-void

    .line 1079
    :cond_1
    :goto_1
    return-void
.end method

.method private addMenuItem(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 9

    .line 781
    move-object v6, p0

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 782
    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 783
    const/16 v0, 0x10

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 784
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v7, v1, v2, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 785
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const v2, -0xe4dabe

    const/high16 v3, 0x41600000    # 14.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pressableRound(Landroid/content/Context;IIFIF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 786
    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 787
    move-object/from16 v1, p7

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 789
    const/high16 v1, 0x41800000    # 16.0f

    move-object v2, p2

    move v3, p4

    invoke-static {p0, p2, v1, p4, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 790
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 791
    move v2, p3

    invoke-static {p0, p3}, Lcom/freebuff/screenagent/Ui;->oval(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 792
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 795
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 796
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 797
    const/high16 v2, 0x41680000    # 14.5f

    const v3, -0xd0a01

    move-object v4, p5

    invoke-static {p0, p5, v2, v3, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 798
    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x645737

    move-object v4, p6

    invoke-static {p0, p6, v2, v3, v8}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 799
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v8, v4, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 800
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 801
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 802
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v0, v8, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 803
    invoke-virtual {v7, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 805
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 806
    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 807
    move-object v1, p1

    invoke-virtual {p1, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 808
    return-void
.end method

.method private addSelectionAndOpen(Lcom/freebuff/screenagent/Selection;Z)V
    .locals 3

    .line 1437
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->attachFab()V

    .line 1438
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    .line 1439
    iget-object p2, p1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_0

    iget-object p2, p1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p1, p1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1440
    :cond_0
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string p2, "You can attach up to 4 selections. Remove one first."

    invoke-virtual {p1, p2}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1441
    :cond_1
    invoke-direct {p0, v2, v2}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1442
    return-void

    .line 1444
    :cond_2
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1445
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz p1, :cond_3

    .line 1446
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/ChatPanel;->setSelections(Ljava/util/List;)V

    .line 1447
    if-eqz p2, :cond_3

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string p2, "Screen capture was not available, so this selection has no thumbnail."

    invoke-virtual {p1, p2}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1449
    :cond_3
    invoke-direct {p0, v2, v2}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1450
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda35;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-wide/16 v0, 0x118

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1453
    return-void
.end method

.method private attachFab()V
    .locals 3

    .line 599
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 601
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 607
    goto :goto_0

    .line 603
    :catchall_0
    move-exception v0

    .line 604
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not add the floating button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 605
    const-string v0, "Could not show the floating button. Check the overlay permission."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 606
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->stopSelf()V

    .line 608
    :goto_0
    return-void

    .line 599
    :cond_1
    :goto_1
    return-void
.end method

.method private beginSelectionMode()V
    .locals 9

    .line 1284
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1285
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatWasOpenBeforeSelection:Z

    .line 1286
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    .line 1287
    :cond_1
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 1288
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1289
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->detachFab()V

    .line 1291
    new-instance v0, Lcom/freebuff/screenagent/SelectionView;

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->selectionListener:Lcom/freebuff/screenagent/SelectionView$Listener;

    invoke-direct {v0, p0, v2}, Lcom/freebuff/screenagent/SelectionView;-><init>(Landroid/content/Context;Lcom/freebuff/screenagent/SelectionView$Listener;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    .line 1292
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v7, 0x300

    const/4 v8, -0x3

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/16 v6, 0x7f6

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1298
    const v2, 0x800033

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1299
    const/4 v2, 0x3

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 1302
    :try_start_0
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    invoke-interface {v2, v3, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1310
    nop

    .line 1311
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selLp:Landroid/view/WindowManager$LayoutParams;

    .line 1312
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    .line 1313
    iput-boolean v1, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    .line 1314
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/SelectionView;->requestFocus()Z

    .line 1315
    return-void

    .line 1303
    :catchall_0
    move-exception v0

    .line 1304
    const-string v2, "ScreenAgentOverlay"

    const-string v3, "Could not start selection mode"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1305
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    .line 1306
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->attachFab()V

    .line 1307
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatWasOpenBeforeSelection:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, v1, v1}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1308
    :cond_2
    const-string v0, "Could not start selection mode."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1309
    return-void

    .line 1284
    :cond_3
    :goto_0
    return-void
.end method

.method private buildHud()V
    .locals 12

    .line 829
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 830
    const/4 v0, 0x0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 831
    const/16 v1, 0x10

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 832
    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {p0, v7}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v6, v1, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 833
    const v1, -0xede5d0

    const/high16 v3, 0x41a00000    # 20.0f

    const v4, -0xc4cd9a

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {p0, v1, v3, v4, v5}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 834
    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {p0, v8}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 835
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 836
    new-instance v3, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda18;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 838
    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0xb21e30

    const-string v9, "\u25cf"

    invoke-static {p0, v9, v3, v4, v1}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->hudStatusDot:Landroid/widget/TextView;

    .line 839
    iget-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->hudStatusDot:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v4, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 841
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 842
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 843
    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {p0, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v2, v0, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 844
    const-string v2, "Agent active"

    const v4, -0xd0a01

    invoke-static {p0, v2, v7, v4, v1}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    .line 845
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 846
    const/high16 v2, 0x41380000    # 11.5f

    const v4, -0x645737

    const-string v11, "Starting\u2026"

    invoke-static {p0, v11, v2, v4, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    .line 847
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 848
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 849
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v0, v2, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 850
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 851
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 852
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 854
    const/4 v4, -0x1

    const/high16 v5, 0x41400000    # 12.0f

    const-string v1, "Stop"

    const v2, -0x9b84

    const v3, -0x1fb59d

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/freebuff/screenagent/Ui;->pillButton(Landroid/content/Context;Ljava/lang/String;IIIF)Landroid/widget/TextView;

    move-result-object v0

    .line 855
    const/4 v1, 0x2

    invoke-virtual {v0, v1, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 856
    invoke-static {p0, v8}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v8}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v10}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 857
    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda19;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 860
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 862
    iput-object v6, p0, Lcom/freebuff/screenagent/OverlayService;->hudRoot:Landroid/widget/LinearLayout;

    .line 863
    return-void
.end method

.method private buildMenuCard()Landroid/widget/LinearLayout;
    .locals 10

    .line 738
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 739
    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 740
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v8, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 741
    const v2, -0xede5d0

    const/high16 v3, 0x41b00000    # 22.0f

    const v4, -0xd3c5a1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {p0, v2, v3, v4, v5}, Lcom/freebuff/screenagent/Ui;->roundRectStroke(Landroid/content/Context;IFIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 742
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 744
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 745
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 746
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 747
    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {p0, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v6

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {p0, v9}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v2, v4, v7, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 748
    const-string v4, "AGENT MENU"

    const/high16 v6, 0x41200000    # 10.0f

    const v7, -0x645737

    invoke-static {p0, v4, v6, v7, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 749
    const v6, 0x3dcccccd    # 0.1f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 750
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v3, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    const-string v3, "\u2715"

    const/high16 v4, 0x41500000    # 13.0f

    invoke-static {p0, v3, v4, v7, v0}, Lcom/freebuff/screenagent/Ui;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 752
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 753
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 754
    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {p0, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v0, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 755
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda8;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 756
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 759
    new-instance v7, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda9;

    invoke-direct {v7, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda9;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-string v2, "\u25a3"

    const v3, 0x339b8cff

    const v4, -0x4b5801

    const-string v5, "Select"

    const-string v6, "Element or region"

    move-object v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v7}, Lcom/freebuff/screenagent/OverlayService;->addMenuItem(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 763
    new-instance v7, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda10;

    invoke-direct {v7, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda10;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-string v2, "\u2726"

    const v3, 0x337c5cff

    const v4, -0x3a4401

    const-string v5, "Ask"

    const-string v6, "Chat without selection"

    invoke-direct/range {v0 .. v7}, Lcom/freebuff/screenagent/OverlayService;->addMenuItem(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 767
    new-instance v7, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda11;

    invoke-direct {v7, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda11;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-string v2, "\u25a2"

    const v3, 0x334de1d0

    const v4, -0x62141f

    const-string v5, "Screenshot"

    const-string v6, "Capture the screen"

    invoke-direct/range {v0 .. v7}, Lcom/freebuff/screenagent/OverlayService;->addMenuItem(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 771
    new-instance v7, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda12;

    invoke-direct {v7, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda12;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-string v2, "\u25a0"

    const v3, 0x33ff647c

    const/16 v4, -0x5145

    const-string v5, "Stop"

    const-string v6, "Stop the agent now"

    invoke-direct/range {v0 .. v7}, Lcom/freebuff/screenagent/OverlayService;->addMenuItem(Landroid/widget/LinearLayout;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 777
    return-object v8
.end method

.method private buildNotification(ZZ)Landroid/app/Notification;
    .locals 6

    .line 409
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/freebuff/screenagent/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 410
    const/high16 v1, 0x24000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 411
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 413
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/freebuff/screenagent/OverlayService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 414
    const-string v4, "com.freebuff.screenagent.action.STOP_AGENT"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 413
    const/4 v4, 0x1

    invoke-static {p0, v4, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 416
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 417
    const-string v3, "com.freebuff.screenagent.action.STOP_SERVICE"

    invoke-virtual {v5, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 416
    const/4 v5, 0x2

    invoke-static {p0, v5, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 421
    if-eqz p1, :cond_0

    const-string p1, "Agent active. Tap to open chat, or press Stop agent."

    goto :goto_0

    .line 422
    :cond_0
    if-eqz p2, :cond_1

    const-string p1, "Floating button is on. Screen capture is on."

    goto :goto_0

    .line 423
    :cond_1
    const-string p1, "Floating button is on. Tap it for the menu, or hold it for chat."

    .line 425
    :goto_0
    new-instance p2, Landroid/app/Notification$Builder;

    const-string v3, "screen_agent_status"

    invoke-direct {p2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 426
    const v3, 0x7f020001

    invoke-virtual {p2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 427
    const-string v5, "Screen Agent"

    invoke-virtual {p2, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    .line 428
    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p2

    new-instance v5, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v5}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 429
    invoke-virtual {v5, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 430
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 431
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 432
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 433
    const-string p2, "service"

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 434
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 435
    const p2, -0x83a301

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setColor(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 436
    const-string p2, "Stop agent"

    invoke-virtual {p1, v3, p2, v1}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 437
    const-string p2, "Close overlay"

    invoke-virtual {p1, v3, p2, v2}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 438
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private cancelSelectionMode()V
    .locals 1

    .line 1331
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    if-eqz v0, :cond_0

    return-void

    .line 1332
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeSelectionWindowOnly()V

    .line 1333
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->attachFab()V

    .line 1334
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatWasOpenBeforeSelection:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1335
    :cond_1
    return-void
.end method

.method private captureRedactedBitmap()Landroid/graphics/Bitmap;
    .locals 4

    .line 1171
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    .line 1172
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->isReady()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 1173
    :cond_0
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v2

    .line 1174
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->sensitiveBounds()Ljava/util/List;

    move-result-object v2

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1176
    :goto_0
    :try_start_0
    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/ScreenCaptureManager;->captureRedacted(Ljava/util/List;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1177
    :catchall_0
    move-exception v0

    .line 1178
    const-string v2, "ScreenAgentOverlay"

    const-string v3, "Screen capture failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1179
    return-object v1

    .line 1172
    :cond_2
    :goto_1
    return-object v1
.end method

.method private clampFabX(I)I
    .locals 2

    .line 559
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 560
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private clampFabY(I)I
    .locals 4

    .line 564
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v0, v2

    .line 565
    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    iget v3, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    sub-int/2addr v2, v3

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 566
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private clearListeningStateInternal()V
    .locals 3

    .line 651
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->listeningTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 652
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 653
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 654
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v2, v1}, Lcom/freebuff/screenagent/ChatPanel;->setListening(Z)V

    .line 655
    :cond_0
    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-eqz v0, :cond_2

    .line 656
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v1}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setMode(Lcom/freebuff/screenagent/FloatingButtonView$Mode;)V

    .line 658
    :cond_2
    return-void
.end method

.method private closeChatInternal(Z)V
    .locals 3

    .line 1020
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-nez v0, :cond_0

    return-void

    .line 1021
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_1

    .line 1022
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/freebuff/screenagent/Ui;->hideKeyboard(Landroid/view/View;)V

    .line 1024
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1027
    goto :goto_0

    .line 1025
    :catchall_0
    move-exception v0

    .line 1026
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not close chat"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1029
    :cond_1
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    .line 1030
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1031
    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-nez p1, :cond_2

    .line 1032
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->ensureHudInternal()V

    .line 1034
    :cond_2
    return-void
.end method

.method private closeMenuInternal()V
    .locals 3

    .line 811
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    if-eqz v0, :cond_0

    .line 813
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 816
    goto :goto_0

    .line 814
    :catchall_0
    move-exception v0

    .line 815
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not close menu"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 818
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    .line 819
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    .line 820
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuLp:Landroid/view/WindowManager$LayoutParams;

    .line 821
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    .line 822
    return-void
.end method

.method private completeSelection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 13

    .line 1390
    move-object v12, p0

    move-object/from16 v8, p6

    .line 1391
    nop

    .line 1392
    nop

    .line 1393
    nop

    .line 1396
    const-wide/16 v0, 0xf0

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v0, v1}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 1397
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->captureRedactedBitmap()Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1398
    if-eqz v1, :cond_1

    .line 1399
    :try_start_1
    new-instance v0, Landroid/graphics/Rect;

    iget v3, v8, Landroid/graphics/Rect;->left:I

    .line 1400
    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v5, v8, Landroid/graphics/Rect;->top:I

    .line 1401
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1402
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget v6, v8, Landroid/graphics/Rect;->right:I

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1403
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    iget v7, v8, Landroid/graphics/Rect;->bottom:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-direct {v0, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1404
    invoke-static {v1, v0}, Lcom/freebuff/screenagent/Images;->crop(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1405
    if-eqz v3, :cond_0

    .line 1406
    const/16 v0, 0x48

    const v4, 0x927c0

    const/16 v5, 0x500

    :try_start_2
    invoke-static {v3, v5, v0, v4}, Lcom/freebuff/screenagent/Images;->toDataUrl(Landroid/graphics/Bitmap;III)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1407
    const/high16 v0, 0x42c00000    # 96.0f

    :try_start_3
    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v3, v0}, Lcom/freebuff/screenagent/Images;->makeThumbnail(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v0, v2

    move-object v2, v3

    goto :goto_0

    .line 1410
    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v4, v2

    goto :goto_3

    .line 1405
    :cond_0
    move-object v0, v2

    move-object v4, v0

    move-object v2, v3

    goto :goto_0

    .line 1410
    :catchall_2
    move-exception v0

    move-object v3, v2

    goto :goto_2

    .line 1398
    :cond_1
    move-object v0, v2

    move-object v4, v0

    .line 1413
    :goto_0
    if-eqz v2, :cond_2

    if-eq v2, v0, :cond_2

    if-eq v2, v1, :cond_2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1414
    :cond_2
    if-eqz v1, :cond_3

    if-eq v1, v0, :cond_3

    if-eq v1, v2, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1417
    :cond_3
    move-object v11, v0

    :goto_1
    move-object v10, v4

    goto :goto_4

    .line 1410
    :catchall_3
    move-exception v0

    move-object v1, v2

    move-object v3, v1

    :goto_2
    move-object v4, v3

    .line 1411
    :goto_3
    :try_start_4
    const-string v5, "ScreenAgentOverlay"

    const-string v6, "Selection capture failed"

    invoke-static {v5, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1413
    if-eqz v3, :cond_4

    if-eqz v3, :cond_4

    if-eq v3, v1, :cond_4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1414
    :cond_4
    if-eqz v1, :cond_5

    if-eqz v1, :cond_5

    if-eq v1, v3, :cond_5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1417
    :cond_5
    move-object v11, v2

    goto :goto_1

    .line 1418
    :goto_4
    nop

    .line 1419
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda40;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v11}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda40;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1434
    return-void

    .line 1413
    :catchall_4
    move-exception v0

    if-eqz v3, :cond_6

    if-eqz v3, :cond_6

    if-eq v3, v1, :cond_6

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1414
    :cond_6
    if-eqz v1, :cond_7

    if-eqz v1, :cond_7

    if-eq v1, v3, :cond_7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1415
    :cond_7
    throw v0
.end method

.method private createNotificationChannel()V
    .locals 5

    .line 397
    nop

    .line 398
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 399
    if-nez v0, :cond_0

    return-void

    .line 400
    :cond_0
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Floating assistant"

    const/4 v3, 0x2

    const-string v4, "screen_agent_status"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 401
    const-string v2, "Ongoing status card for the floating Screen Agent button."

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 402
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 403
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 404
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 405
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 406
    return-void
.end method

.method private detachFab()V
    .locals 3

    .line 611
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 613
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 616
    goto :goto_0

    .line 614
    :catchall_0
    move-exception v0

    .line 615
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not remove the floating button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 617
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    .line 618
    return-void

    .line 611
    :cond_1
    :goto_1
    return-void
.end method

.method private dismissConfirmInternal()V
    .locals 3

    .line 1623
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    if-eqz v0, :cond_0

    .line 1625
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->confirmRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1628
    goto :goto_0

    .line 1626
    :catchall_0
    move-exception v0

    .line 1627
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not dismiss confirmation dialog"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1630
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    .line 1631
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmLp:Landroid/view/WindowManager$LayoutParams;

    .line 1632
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    .line 1633
    return-void
.end method

.method private ensureForeground(ZZ)V
    .locals 3

    .line 442
    invoke-direct {p0, p1, p2}, Lcom/freebuff/screenagent/OverlayService;->buildNotification(ZZ)Landroid/app/Notification;

    move-result-object p1

    .line 444
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    const/16 v2, 0x412

    if-lt v0, v1, :cond_1

    .line 445
    nop

    .line 446
    if-eqz p2, :cond_0

    const p2, 0x40000020    # 2.0000076f

    goto :goto_0

    :cond_0
    const/high16 p2, 0x40000000    # 2.0f

    .line 447
    :goto_0
    invoke-virtual {p0, v2, p1, p2}, Lcom/freebuff/screenagent/OverlayService;->startForeground(ILandroid/app/Notification;I)V

    .line 448
    goto :goto_2

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_3

    .line 449
    nop

    .line 450
    if-eqz p2, :cond_2

    const/16 p2, 0x20

    goto :goto_1

    :cond_2
    const/4 p2, 0x0

    .line 449
    :goto_1
    invoke-virtual {p0, v2, p1, p2}, Lcom/freebuff/screenagent/OverlayService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_2

    .line 452
    :cond_3
    invoke-virtual {p0, v2, p1}, Lcom/freebuff/screenagent/OverlayService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 456
    :goto_2
    goto :goto_3

    .line 454
    :catchall_0
    move-exception p1

    .line 455
    const-string p2, "ScreenAgentOverlay"

    const-string v0, "startForeground failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 457
    :goto_3
    return-void
.end method

.method private ensureHudInternal()V
    .locals 8

    .line 866
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudVisible:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 867
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudRoot:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->buildHud()V

    .line 868
    :cond_1
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateMetrics()V

    .line 869
    const/high16 v0, 0x435c0000    # 220.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 870
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x328

    const/4 v7, -0x3

    const/4 v4, -0x2

    const/16 v5, 0x7f6

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudLp:Landroid/view/WindowManager$LayoutParams;

    .line 879
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudLp:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 880
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 882
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudRoot:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->hudLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudVisible:Z

    .line 884
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->startHudPulse()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 887
    goto :goto_0

    .line 885
    :catchall_0
    move-exception v0

    .line 886
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not show the agent status bar"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 888
    :goto_0
    return-void

    .line 866
    :cond_2
    :goto_1
    return-void
.end method

.method private static varargs firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1456
    if-eqz p0, :cond_1

    .line 1457
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 1458
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1457
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1461
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private handleElementSelection(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;)V
    .locals 9

    .line 1338
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    if-nez v0, :cond_e

    if-eqz p1, :cond_e

    iget-object v0, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    goto/16 :goto_b

    .line 1339
    :cond_0
    new-instance v7, Landroid/graphics/Rect;

    iget-object v0, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    invoke-direct {v7, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1340
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_d

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_a

    .line 1342
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    .line 1343
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeSelectionWindowOnly()V

    .line 1345
    iget-boolean v0, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->sensitive:Z

    .line 1346
    if-eqz v0, :cond_2

    .line 1347
    const-string v1, "Password field"

    move-object v3, v1

    goto :goto_2

    .line 1348
    :cond_2
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_4
    :goto_0
    const-string v1, "Element"

    :goto_1
    move-object v3, v1

    .line 1349
    :goto_2
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->packageName:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_5

    move-object v8, v2

    goto :goto_3

    :cond_5
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->packageName:Ljava/lang/String;

    move-object v8, v1

    .line 1350
    :goto_3
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->role:Ljava/lang/String;

    if-eqz v1, :cond_7

    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->role:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_4

    :cond_6
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->role:Ljava/lang/String;

    goto :goto_5

    :cond_7
    :goto_4
    const-string v1, "view"

    .line 1351
    :goto_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Element ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ") "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1352
    if-eqz v0, :cond_8

    const-string v4, "[REDACTED]"

    goto :goto_6

    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x3c

    invoke-static {v3, v6}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_6
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1353
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9

    move-object v4, v2

    goto :goto_7

    :cond_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " in "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_7
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1354
    iget-boolean v4, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->clickable:Z

    if-eqz v4, :cond_a

    const-string v4, ", clickable"

    goto :goto_8

    :cond_a
    move-object v4, v2

    :goto_8
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1355
    iget-boolean v4, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->editable:Z

    if-eqz v4, :cond_b

    const-string v2, ", editable"

    :cond_b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1356
    iget-object v5, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->selector:Ljava/lang/String;

    .line 1357
    if-eqz v0, :cond_c

    const/4 p1, 0x0

    goto :goto_9

    :cond_c
    iget-object v0, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->text:Ljava/lang/String;

    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->desc:Ljava/lang/String;

    filled-new-array {v0, v1, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/OverlayService;->firstNonEmpty([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x12c

    invoke-static {p1, v0}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    :goto_9
    move-object v6, p1

    .line 1359
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda23;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda23;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1360
    return-void

    .line 1340
    :cond_d
    :goto_a
    return-void

    .line 1338
    :cond_e
    :goto_b
    return-void
.end method

.method private handleRegionSelection(Landroid/graphics/Rect;)V
    .locals 8

    .line 1363
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    if-nez v0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 1364
    :cond_0
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 1365
    new-instance v5, Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    .line 1366
    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v3, p1, Landroid/graphics/Rect;->top:I

    .line 1367
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget v2, v0, v2

    iget v4, p1, Landroid/graphics/Rect;->right:I

    .line 1368
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x1

    aget v0, v0, v4

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    .line 1369
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v5, v1, v3, v2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1370
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_5

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-gtz p1, :cond_1

    goto/16 :goto_3

    .line 1374
    :cond_1
    iput-boolean v4, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    .line 1375
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeSelectionWindowOnly()V

    .line 1377
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object p1

    .line 1378
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->foregroundPackage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->foregroundPackage()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    :goto_0
    const-string p1, ""

    :goto_1
    move-object v6, p1

    .line 1379
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result p1

    .line 1380
    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 1381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Region "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00d7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1382
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Region at "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, v5, Landroid/graphics/Rect;->left:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v7, v5, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " on "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 1383
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "the current screen"

    goto :goto_2

    :cond_4
    move-object v0, v6

    :goto_2
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1384
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda15;

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda15;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1385
    return-void

    .line 1371
    :cond_5
    :goto_3
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->cancelSelectionMode()V

    .line 1372
    return-void

    .line 1363
    :cond_6
    :goto_4
    return-void
.end method

.method private hideOverlaysInternal()V
    .locals 2

    .line 1067
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1068
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    .line 1069
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hiddenOverlays:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1070
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1071
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->menuLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1072
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1073
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudRoot:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1074
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->selLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1075
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->confirmLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->addHidden(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;)V

    .line 1076
    return-void

    .line 1067
    :cond_2
    :goto_1
    return-void
.end method

.method private installChatInsetsListener()V
    .locals 2

    .line 989
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatInsetsInstalled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-nez v0, :cond_0

    goto :goto_0

    .line 990
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatInsetsInstalled:Z

    .line 991
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda31;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 1016
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestApplyInsets()V

    .line 1017
    return-void

    .line 989
    :cond_1
    :goto_0
    return-void
.end method

.method public static isCaptureActive()Z
    .locals 1

    .line 74
    sget-boolean v0, Lcom/freebuff/screenagent/OverlayService;->running:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isRunning()Z
    .locals 1

    .line 70
    sget-boolean v0, Lcom/freebuff/screenagent/OverlayService;->running:Z

    return v0
.end method

.method static synthetic lambda$onCreate$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 238
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "screen-agent-overlay-worker"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 239
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 240
    return-object v0
.end method

.method static synthetic lambda$requestConfirmation$27(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;Lcom/freebuff/screenagent/ConfirmCard$Decision;)V
    .locals 0

    .line 1551
    if-nez p2, :cond_0

    sget-object p2, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    :cond_0
    invoke-virtual {p0, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 1552
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1553
    return-void
.end method

.method private launchCaptureRequest()V
    .locals 3

    .line 1185
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/freebuff/screenagent/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.freebuff.screenagent.action.REQUEST_CAPTURE"

    .line 1186
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 1187
    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 1188
    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1192
    goto :goto_0

    .line 1189
    :catchall_0
    move-exception v0

    .line 1190
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not open MainActivity for capture"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1191
    const-string v0, "Open Screen Agent and tap \u201cAllow screen capture\u201d."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1193
    :goto_0
    return-void
.end method

.method private menuLeftFor(I)I
    .locals 3

    .line 711
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float v0, v0

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    int-to-float v1, v1

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 712
    :goto_0
    const/high16 v1, 0x40800000    # 4.0f

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr v0, p1

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v0, v1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    add-int/2addr v0, v2

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v0, v1

    .line 713
    :goto_1
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    .line 714
    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    sub-int/2addr v2, p1

    sub-int/2addr v2, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private menuTopFor(I)I
    .locals 5

    .line 718
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    div-int/lit8 v1, p1, 0x2

    sub-int/2addr v0, v1

    .line 719
    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v1, v3

    .line 720
    iget v3, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    iget v4, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    sub-int/2addr v3, v4

    sub-int/2addr v3, p1

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p1

    sub-int/2addr v3, p1

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 721
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private onFabTapped()V
    .locals 1

    .line 621
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 622
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    if-eqz v0, :cond_1

    .line 623
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 624
    return-void

    .line 626
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 627
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 628
    return-void

    .line 630
    :cond_2
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->openMenu()V

    .line 631
    return-void

    .line 621
    :cond_3
    :goto_0
    return-void
.end method

.method private openChatForListening()V
    .locals 1

    .line 634
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 635
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 636
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 637
    return-void

    .line 639
    :cond_1
    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 640
    return-void
.end method

.method private openChatInternal(ZZ)V
    .locals 8

    .line 927
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 928
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 929
    :cond_1
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    if-eqz v0, :cond_2

    return-void

    .line 931
    :cond_2
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz v0, :cond_5

    .line 932
    if-eqz p2, :cond_3

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->startListeningPulseInternal()V

    .line 933
    :cond_3
    if-eqz p1, :cond_4

    .line 934
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda42;

    invoke-direct {p2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda42;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-wide/16 v0, 0x78

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 938
    :cond_4
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->scrollToBottom()V

    .line 939
    return-void

    .line 942
    :cond_5
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateMetrics()V

    .line 943
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v0, v1

    const/high16 v1, 0x43d70000    # 430.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 944
    const/high16 v0, 0x43700000    # 240.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 945
    int-to-float v1, v0

    const v2, 0x3f23d70a    # 0.64f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 946
    const/high16 v2, 0x44200000    # 640.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 947
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v0, v2

    const/high16 v2, 0x43960000    # 300.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 949
    iput v4, p0, Lcom/freebuff/screenagent/OverlayService;->chatBaseHeight:I

    .line 950
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatTopY:I

    .line 951
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v6, 0x120

    const/4 v7, -0x3

    const/16 v5, 0x7f6

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    .line 957
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 958
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatTopY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 959
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    .line 960
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_6

    .line 961
    const/16 v1, 0x30

    goto :goto_0

    .line 962
    :cond_6
    const/16 v1, 0x10

    :goto_0
    or-int/lit8 v1, v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 965
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 970
    nop

    .line 971
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    .line 972
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->installChatInsetsListener()V

    .line 973
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 975
    if-eqz p2, :cond_7

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->startListeningPulseInternal()V

    .line 976
    :cond_7
    if-eqz p1, :cond_8

    .line 977
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda43;

    invoke-direct {p2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda43;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    const-wide/16 v0, 0xa0

    invoke-virtual {p1, p2, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 981
    :cond_8
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->scrollToBottom()V

    .line 982
    return-void

    .line 966
    :catchall_0
    move-exception p1

    .line 967
    const-string p2, "ScreenAgentOverlay"

    const-string v0, "Could not open chat"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 968
    const-string p1, "Could not open the chat panel."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 969
    return-void

    .line 927
    :cond_9
    :goto_1
    return-void
.end method

.method private openMenu()V
    .locals 12

    .line 665
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 666
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 668
    new-instance v0, Lcom/freebuff/screenagent/KeyInterceptLayout;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/KeyInterceptLayout;-><init>(Landroid/content/Context;)V

    .line 669
    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setBackgroundColor(I)V

    .line 670
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setClickable(Z)V

    .line 671
    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda3;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 672
    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda4;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setBackListener(Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;)V

    .line 677
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->buildMenuCard()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 678
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 679
    const/high16 v3, 0x43620000    # 226.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    .line 680
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 681
    const v5, 0x800033

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 682
    invoke-direct {p0, v3}, Lcom/freebuff/screenagent/OverlayService;->menuLeftFor(I)I

    move-result v3

    iput v3, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 683
    const/high16 v3, 0x437c0000    # 252.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {p0, v3}, Lcom/freebuff/screenagent/OverlayService;->menuTopFor(I)I

    move-result v3

    iput v3, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 684
    invoke-virtual {v0, v2, v4}, Lcom/freebuff/screenagent/KeyInterceptLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 686
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v10, 0x300

    const/4 v11, -0x3

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/16 v9, 0x7f6

    move-object v6, v3

    invoke-direct/range {v6 .. v11}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 692
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 693
    const/16 v4, 0x33

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 697
    :try_start_0
    iget-object v4, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {v4, v0, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 702
    nop

    .line 703
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    .line 704
    iput-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    .line 705
    iput-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->menuLp:Landroid/view/WindowManager$LayoutParams;

    .line 706
    iput-boolean v1, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    .line 707
    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda5;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/KeyInterceptLayout;->post(Ljava/lang/Runnable;)Z

    .line 708
    return-void

    .line 698
    :catchall_0
    move-exception v0

    .line 699
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not open menu"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 700
    const-string v0, "Could not open the menu."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 701
    return-void

    .line 665
    :cond_1
    :goto_0
    return-void
.end method

.method private positionMenuCard()V
    .locals 3

    .line 725
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_1

    .line 726
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    .line 727
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    .line 728
    if-lez v0, :cond_3

    if-gtz v1, :cond_1

    goto :goto_0

    .line 729
    :cond_1
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 730
    if-nez v2, :cond_2

    return-void

    .line 731
    :cond_2
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 732
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->menuLeftFor(I)I

    move-result v0

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 733
    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->menuTopFor(I)I

    move-result v0

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 734
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->menuCard:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 735
    return-void

    .line 728
    :cond_3
    :goto_0
    return-void

    .line 725
    :cond_4
    :goto_1
    return-void
.end method

.method private postUi(Ljava/lang/Runnable;)V
    .locals 2

    .line 356
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 357
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda7;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 360
    return-void
.end method

.method private updateWakeLock(Z)V
    .locals 4

    :try_start_0
    if-nez p1, :release

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :check

    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-nez v1, :done

    const/16 v2, 0xa

    const-string v3, "ScreenAgent:capture"

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :done

    :check
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-nez v1, :done

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    goto :done

    :release
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :done

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :done

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    return-void

    :catchall_0
    move-exception v0

    return-void
.end method

.method private refreshForeground()V
    .locals 5

    .line 460
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 461
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    iget-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-virtual {v3}, Lcom/freebuff/screenagent/ScreenCaptureManager;->isReady()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    or-int v4, v0, v1

    invoke-direct {p0, v4}, Lcom/freebuff/screenagent/OverlayService;->updateWakeLock(Z)V

    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->ensureForeground(ZZ)V

    .line 462
    return-void
.end method

.method private releaseCaptureInternal()V
    .locals 3

    .line 1158
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    if-eqz v0, :cond_0

    .line 1160
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1163
    goto :goto_0

    .line 1161
    :catchall_0
    move-exception v0

    .line 1162
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not release screen capture"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1164
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    .line 1166
    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    .line 1167
    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Settings;->setCaptureReady(Landroid/content/Context;Z)V

    .line 1168
    return-void
.end method

.method private removeHudInternal()V
    .locals 3

    .line 891
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudRoot:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudVisible:Z

    if-eqz v0, :cond_0

    .line 893
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudRoot:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 896
    goto :goto_0

    .line 894
    :catchall_0
    move-exception v0

    .line 895
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not remove the agent status bar"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 898
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudVisible:Z

    .line 899
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->stopHudPulse()V

    .line 900
    return-void
.end method

.method private removeSelection(Ljava/lang/String;)V
    .locals 3

    .line 1045
    if-nez p1, :cond_0

    return-void

    .line 1046
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1047
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1048
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/freebuff/screenagent/Selection;

    .line 1049
    iget-object v2, v1, Lcom/freebuff/screenagent/Selection;->id:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1050
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 1051
    iget-object p1, v1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    iget-object p1, v1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, v1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_1

    .line 1054
    :cond_1
    goto :goto_0

    .line 1055
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/ChatPanel;->setSelections(Ljava/util/List;)V

    .line 1056
    :cond_3
    return-void
.end method

.method private removeSelectionWindowOnly()V
    .locals 3

    .line 1318
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    if-eqz v0, :cond_0

    .line 1320
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1323
    goto :goto_0

    .line 1321
    :catchall_0
    move-exception v0

    .line 1322
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not remove selection view"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1325
    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionView:Lcom/freebuff/screenagent/SelectionView;

    .line 1326
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selLp:Landroid/view/WindowManager$LayoutParams;

    .line 1327
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionVisible:Z

    .line 1328
    return-void
.end method

.method private resolvePendingConfirm(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V
    .locals 2

    .line 1636
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->pendingConfirmCallback:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    if-nez v0, :cond_0

    return-void

    .line 1637
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->dismissConfirmInternal()V

    .line 1638
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->pendingConfirmCallback:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    .line 1639
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->pendingConfirmCallback:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    .line 1640
    if-eqz v0, :cond_1

    .line 1642
    :try_start_0
    invoke-interface {v0, p1}, Lcom/freebuff/screenagent/ConfirmCard$Callback;->onDecision(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1645
    goto :goto_0

    .line 1643
    :catchall_0
    move-exception p1

    .line 1644
    const-string v0, "ScreenAgentOverlay"

    const-string v1, "Confirmation callback failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1647
    :cond_1
    :goto_0
    return-void
.end method

.method private restoreOverlaysInternal()V
    .locals 5

    .line 1096
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    if-nez v0, :cond_0

    return-void

    .line 1097
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->overlaysHidden:Z

    .line 1098
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hiddenOverlays:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;

    .line 1099
    iget-object v3, v2, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->view:Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1100
    iget-object v3, v2, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v2, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->flags:I

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1102
    :try_start_0
    iget-object v3, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v4, v2, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->view:Landroid/view/View;

    iget-object v2, v2, Lcom/freebuff/screenagent/OverlayService$HiddenOverlay;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v3, v4, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1105
    goto :goto_1

    .line 1103
    :catchall_0
    move-exception v2

    .line 1104
    const-string v3, "ScreenAgentOverlay"

    const-string v4, "Could not restore an overlay"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1106
    :goto_1
    goto :goto_0

    .line 1107
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hiddenOverlays:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1108
    return-void
.end method

.method private runOnMainSync(Ljava/lang/Runnable;)V
    .locals 3

    .line 363
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 364
    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    .line 365
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 366
    return-void

    .line 368
    :cond_1
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 369
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0, p1, v0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda37;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x6

    invoke-virtual {v0, v1, v2, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "ScreenAgentOverlay"

    const-string v0, "Main-thread wait timed out"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 380
    :cond_2
    goto :goto_0

    .line 378
    :catch_0
    move-exception p1

    .line 379
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 381
    :goto_0
    return-void
.end method

.method private setupCapture(ILandroid/content/Intent;)V
    .locals 3

    .line 1123
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    return-void

    .line 1124
    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_3

    if-nez p2, :cond_1

    goto :goto_2

    .line 1132
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/freebuff/screenagent/OverlayService;->ensureForeground(ZZ)V

    .line 1133
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->releaseCaptureInternal()V

    .line 1134
    new-instance v0, Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/ScreenCaptureManager;-><init>(Landroid/content/Context;)V

    .line 1135
    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;

    invoke-direct {v2, p0, v0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;-><init>(Lcom/freebuff/screenagent/OverlayService;Lcom/freebuff/screenagent/ScreenCaptureManager;)V

    invoke-virtual {v0, p1, p2, v2}, Lcom/freebuff/screenagent/ScreenCaptureManager;->start(ILandroid/content/Intent;Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;)V

    .line 1144
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    .line 1145
    sput-boolean v1, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    .line 1146
    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Settings;->setCaptureReady(Landroid/content/Context;Z)V

    .line 1147
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 1148
    const-string p1, "Screen capture is on."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1154
    goto :goto_1

    .line 1149
    :catchall_0
    move-exception p1

    .line 1150
    const-string p2, "ScreenAgentOverlay"

    const-string v0, "Could not start screen capture"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1151
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->releaseCaptureInternal()V

    .line 1152
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 1153
    const-string p1, "Could not start screen capture. Try again."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1155
    :goto_1
    return-void

    .line 1125
    :cond_3
    :goto_2
    const-string p1, "Screen capture was not allowed."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1126
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 1127
    return-void
.end method

.method private setupFloatingButton()V
    .locals 7

    .line 469
    new-instance v0, Lcom/freebuff/screenagent/FloatingButtonView;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/FloatingButtonView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    .line 470
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    iget v3, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    const/16 v5, 0x308

    const/4 v6, -0x3

    const/16 v4, 0x7f6

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    .line 477
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 479
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 480
    nop

    .line 481
    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    sub-int/2addr v1, v2

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 482
    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    int-to-float v1, v1

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    add-int/2addr v2, v1

    .line 483
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->hasFabPosition(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Settings;->fabX(Landroid/content/Context;I)I

    move-result v0

    .line 484
    :cond_0
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->hasFabPosition(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Settings;->fabY(Landroid/content/Context;I)I

    move-result v2

    .line 485
    :cond_1
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->clampFabX(I)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 486
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v2}, Lcom/freebuff/screenagent/OverlayService;->clampFabY(I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 488
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    const-string v1, "Screen Agent. Tap for menu. Hold for chat."

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 489
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda38;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 490
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$3;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$3;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 556
    return-void
.end method

.method private showConfirmInternal(Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/freebuff/screenagent/ConfirmCard$Callback;",
            ")V"
        }
    .end annotation

    .line 1573
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz v0, :cond_0

    .line 1574
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-interface {p3, p1}, Lcom/freebuff/screenagent/ConfirmCard$Callback;->onDecision(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    .line 1575
    return-void

    .line 1577
    :cond_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    if-eqz v0, :cond_1

    .line 1578
    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->resolvePendingConfirm(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    .line 1580
    :cond_1
    iput-object p3, p0, Lcom/freebuff/screenagent/OverlayService;->pendingConfirmCallback:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    .line 1582
    new-instance v0, Lcom/freebuff/screenagent/KeyInterceptLayout;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/KeyInterceptLayout;-><init>(Landroid/content/Context;)V

    .line 1583
    const v1, -0x19f5f0e2

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setBackgroundColor(I)V

    .line 1584
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setClickable(Z)V

    .line 1585
    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda16;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/KeyInterceptLayout;->setBackListener(Lcom/freebuff/screenagent/KeyInterceptLayout$BackListener;)V

    .line 1590
    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda17;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-static {p0, p1, p2, v2}, Lcom/freebuff/screenagent/ConfirmCard;->build(Landroid/content/Context;Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)Landroid/view/View;

    move-result-object p1

    .line 1591
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1592
    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1593
    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 1594
    invoke-virtual {p2, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1595
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {p0, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p2, v3, v5, v2, v4}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 1596
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1597
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    invoke-direct {p1, v3, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, p2, p1}, Lcom/freebuff/screenagent/KeyInterceptLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1599
    new-instance p1, Landroid/view/WindowManager$LayoutParams;

    const/16 v9, 0x300

    const/4 v10, -0x3

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/16 v8, 0x7f6

    move-object v5, p1

    invoke-direct/range {v5 .. v10}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 1605
    const p2, 0x800033

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 1606
    const/16 p2, 0x33

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 1610
    :try_start_0
    iget-object p2, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    invoke-interface {p2, v0, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1616
    nop

    .line 1617
    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->confirmRoot:Lcom/freebuff/screenagent/KeyInterceptLayout;

    .line 1618
    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->confirmLp:Landroid/view/WindowManager$LayoutParams;

    .line 1619
    iput-boolean v1, p0, Lcom/freebuff/screenagent/OverlayService;->confirmVisible:Z

    .line 1620
    return-void

    .line 1611
    :catchall_0
    move-exception p1

    .line 1612
    const-string p2, "ScreenAgentOverlay"

    const-string v0, "Could not show confirmation dialog"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1613
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->pendingConfirmCallback:Lcom/freebuff/screenagent/ConfirmCard$Callback;

    .line 1614
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-interface {p3, p1}, Lcom/freebuff/screenagent/ConfirmCard$Callback;->onDecision(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    .line 1615
    return-void
.end method

.method private snapFabToNearestEdge()V
    .locals 10

    .line 570
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 571
    iget v2, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v2, v4

    .line 572
    iget v4, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    iget v5, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    sub-int/2addr v4, v5

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 573
    iget-object v4, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v4, v4, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-direct {p0, v4}, Lcom/freebuff/screenagent/OverlayService;->clampFabX(I)I

    move-result v4

    .line 574
    iget-object v5, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {p0, v5}, Lcom/freebuff/screenagent/OverlayService;->clampFabY(I)I

    move-result v5

    .line 575
    nop

    .line 576
    sub-int v6, v0, v4

    .line 577
    sub-int v7, v5, v2

    .line 578
    sub-int v8, v3, v5

    .line 579
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 580
    if-ne v8, v4, :cond_0

    move v2, v5

    goto :goto_0

    .line 581
    :cond_0
    if-ne v8, v6, :cond_1

    move v1, v0

    move v2, v5

    goto :goto_0

    .line 582
    :cond_1
    if-ne v8, v7, :cond_2

    move v1, v4

    goto :goto_0

    .line 583
    :cond_2
    move v2, v3

    move v1, v4

    .line 584
    :goto_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 585
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 586
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateFabLayout()V

    .line 587
    return-void
.end method

.method private startHudPulse()V
    .locals 4

    .line 903
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    return-void

    .line 904
    :cond_0
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    .line 905
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x28a

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 906
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 907
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 908
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda25;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 911
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 912
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3e800000    # 0.25f
    .end array-data
.end method

.method private startListeningPulseInternal()V
    .locals 4

    .line 643
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->listeningTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 644
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 645
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    sget-object v2, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->LISTENING:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    invoke-virtual {v1, v2}, Lcom/freebuff/screenagent/FloatingButtonView;->setMode(Lcom/freebuff/screenagent/FloatingButtonView$Mode;)V

    .line 646
    :cond_0
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1, v0}, Lcom/freebuff/screenagent/ChatPanel;->setListening(Z)V

    .line 647
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->listeningTimeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x960

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 648
    return-void
.end method

.method private startSelectionModeFromMenu()V
    .locals 3

    .line 1257
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1258
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1259
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v2, "Stop the agent before you select something."

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1260
    :cond_0
    invoke-direct {p0, v1, v1}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1261
    return-void

    .line 1263
    :cond_1
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v0

    if-nez v0, :cond_2

    .line 1264
    const-string v0, "Accessibility is off. Open Screen Agent and enable the accessibility service first."

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 1265
    return-void

    .line 1267
    :cond_2
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->isCaptureReady()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1268
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v2, "Screen capture is off. Opening Screen Agent to ask for it. After you allow it, tap Select again."

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1269
    :cond_3
    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    .line 1270
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 1271
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1272
    const-string v0, "Allow screen capture in Screen Agent."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1273
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->launchCaptureRequest()V

    .line 1274
    return-void

    .line 1276
    :cond_4
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_5

    .line 1277
    const-string v0, "You can attach up to 4 selections. Remove one first."

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 1278
    return-void

    .line 1280
    :cond_5
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->beginSelectionMode()V

    .line 1281
    return-void
.end method

.method private stopHudPulse()V
    .locals 2

    .line 915
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 916
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 917
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudPulse:Landroid/animation/ValueAnimator;

    .line 919
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudStatusDot:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudStatusDot:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 920
    :cond_1
    return-void
.end method

.method private takeScreenshotAttachment()V
    .locals 3

    .line 1469
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1470
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1471
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v2, "Stop the agent before taking a screenshot."

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1472
    :cond_0
    invoke-direct {p0, v1, v1}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1473
    return-void

    .line 1475
    :cond_1
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->isCaptureReady()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1476
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v2, "Screen capture is off. Opening Screen Agent to ask for it. After you allow it, tap Screenshot again."

    invoke-virtual {v0, v2}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1477
    :cond_2
    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    .line 1478
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 1479
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1480
    const-string v0, "Allow screen capture in Screen Agent."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 1481
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->launchCaptureRequest()V

    .line 1482
    return-void

    .line 1484
    :cond_3
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x4

    if-lt v0, v2, :cond_4

    .line 1485
    const-string v0, "You can attach up to 4 selections. Remove one first."

    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatWithSystemError(Ljava/lang/String;)V

    .line 1486
    return-void

    .line 1489
    :cond_4
    nop

    .line 1490
    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    .line 1491
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 1492
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1493
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->detachFab()V

    .line 1495
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda24;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1541
    return-void
.end method

.method private updateFabLayout()V
    .locals 3

    .line 590
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 592
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 595
    goto :goto_0

    .line 593
    :catchall_0
    move-exception v0

    .line 594
    const-string v1, "ScreenAgentOverlay"

    const-string v2, "Could not move the floating button"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 596
    :goto_0
    return-void

    .line 590
    :cond_1
    :goto_1
    return-void
.end method

.method private updateMetrics()V
    .locals 3

    .line 384
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 385
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lcom/freebuff/screenagent/OverlayService;->screenW:I

    .line 386
    aget v0, v0, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    .line 387
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->statusBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->statusBarH:I

    .line 388
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->navBarHeight(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    .line 389
    const/high16 v0, 0x42900000    # 72.0f

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabSizePx:I

    .line 390
    return-void
.end method


# virtual methods
.method public buildObservation(ZLjava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    .line 1216
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1218
    :try_start_0
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v1

    .line 1219
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->observe()Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1220
    :goto_0
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v2

    .line 1221
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_1

    .line 1222
    new-instance v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    invoke-direct {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;-><init>()V

    .line 1223
    aget v5, v2, v3

    iput v5, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->width:I

    .line 1224
    aget v5, v2, v4

    iput v5, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->height:I

    .line 1226
    :cond_1
    iget v5, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->width:I

    if-gtz v5, :cond_2

    aget v3, v2, v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->width:I

    .line 1227
    :cond_2
    iget v3, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->height:I

    if-gtz v3, :cond_3

    aget v2, v2, v4

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->height:I

    .line 1229
    :cond_3
    const-string v2, "app"

    iget-object v3, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->app:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ""

    if-nez v3, :cond_4

    move-object v3, v4

    goto :goto_1

    :cond_4
    :try_start_1
    iget-object v3, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->app:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1230
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1231
    const-string v3, "width"

    iget v5, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->width:I

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1232
    const-string v3, "height"

    iget v5, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->height:I

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1233
    const-string v3, "screen"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1234
    const-string v2, "visibleText"

    iget-object v3, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->visibleText:Ljava/lang/String;

    if-nez v3, :cond_5

    move-object v3, v4

    goto :goto_2

    :cond_5
    iget-object v3, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->visibleText:Ljava/lang/String;

    :goto_2
    const/16 v5, 0x1770

    invoke-static {v3, v5}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-direct {p0, p2, v3}, Lcom/freebuff/screenagent/OverlayService;->logScreenText(Ljava/lang/String;Ljava/lang/String;)V

    .line 1235
    const-string v2, "note"

    if-nez p2, :cond_6

    move-object p2, v4

    :cond_6
    const/16 v3, 0x1f4

    invoke-static {p2, v3}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1236
    const-string p2, "elements"

    iget-object v2, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->elements:Lorg/json/JSONArray;

    if-nez v2, :cond_7

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    goto :goto_3

    :cond_7
    iget-object v1, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->elements:Lorg/json/JSONArray;

    :goto_3
    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1238
    if-eqz p1, :cond_9

    .line 1239
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->captureRedactedBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 1240
    if-eqz p1, :cond_9

    .line 1241
    const/16 p2, 0x48

    const v1, 0x927c0

    const/16 v2, 0x500

    invoke-static {p1, v2, p2, v1}, Lcom/freebuff/screenagent/Images;->toDataUrl(Landroid/graphics/Bitmap;III)Ljava/lang/String;

    move-result-object p2

    .line 1242
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1243
    :cond_8
    if-eqz p2, :cond_9

    const-string p1, "screenshot"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1248
    :cond_9
    goto :goto_4

    .line 1246
    :catchall_0
    move-exception p1

    .line 1247
    const-string p2, "ScreenAgentOverlay"

    const-string v1, "Could not build observation"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1249
    :goto_4
    return-object v0
.end method

.method private logScreenText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    if-eqz p1, :lst_has_note

    const-string p1, "Visible screen text"

    :lst_has_note
    move-object v0, p0

    const-string v1, ""

    const/4 v2, 0x0

    const-string v3, "screen"

    move-object v4, p1

    const-string v5, "info"

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public cancelPendingConfirmation()V
    .locals 1

    .line 1569
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda14;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1570
    return-void
.end method

.method public captureObservation(ZLjava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 1201
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->hideOverlaysForAction()V

    .line 1203
    const-wide/16 v0, 0xc8

    :try_start_0
    invoke-static {v0, v1}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 1204
    invoke-virtual {p0, p1, p2}, Lcom/freebuff/screenagent/OverlayService;->buildObservation(ZLjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1206
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->restoreOverlaysAfterAction()V

    .line 1204
    return-object p1

    .line 1206
    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->restoreOverlaysAfterAction()V

    .line 1207
    throw p1
.end method

.method public ensureOverlaysVisibleSync()V
    .locals 1

    .line 1111
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda20;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->runOnMainSync(Ljava/lang/Runnable;)V

    .line 1112
    return-void
.end method

.method public getSelectionsSnapshot()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/freebuff/screenagent/Selection;",
            ">;"
        }
    .end annotation

    .line 1666
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 1667
    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0, v0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;-><init>(Lcom/freebuff/screenagent/OverlayService;[Ljava/lang/Object;)V

    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->runOnMainSync(Ljava/lang/Runnable;)V

    .line 1668
    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 1669
    instance-of v1, v0, Ljava/util/List;

    if-eqz v1, :cond_0

    .line 1670
    check-cast v0, Ljava/util/List;

    .line 1671
    return-object v0

    .line 1673
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public hideOverlaysForAction()V
    .locals 1

    .line 1063
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda45;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda45;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->runOnMainSync(Ljava/lang/Runnable;)V

    .line 1064
    return-void
.end method

.method public isCaptureReady()Z
    .locals 1

    .line 1119
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isWithinScope(Lcom/freebuff/screenagent/AgentAccessibilityService;)Z
    .locals 3

    .line 1658
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->allowedApps(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 1659
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 1660
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 1661
    :cond_1
    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->foregroundPackage()Ljava/lang/String;

    move-result-object p1

    .line 1662
    if-eqz p1, :cond_2

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    return v2
.end method

.method synthetic lambda$addSelectionAndOpen$24$com-freebuff-screenagent-OverlayService()V
    .locals 1

    .line 1451
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->focusInput()V

    .line 1452
    :cond_0
    return-void
.end method

.method synthetic lambda$buildHud$12$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 0

    .line 836
    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    return-void
.end method

.method synthetic lambda$buildHud$13$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 1

    .line 858
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const-string v0, "HUD red Stop button"

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/AgentRunner;->stopWithSource(Ljava/lang/String;)V

    .line 859
    :cond_0
    return-void
.end method

.method synthetic lambda$buildMenuCard$10$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 0

    .line 768
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 769
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->takeScreenshotAttachment()V

    .line 770
    return-void
.end method

.method synthetic lambda$buildMenuCard$11$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 1

    .line 772
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 773
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const-string v0, "menu Stop button"

    invoke-virtual {p1, v0}, Lcom/freebuff/screenagent/AgentRunner;->stopWithSource(Ljava/lang/String;)V

    goto :goto_0

    .line 774
    :cond_0
    const-string p1, "No agent task is running."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 775
    :goto_0
    return-void
.end method

.method synthetic lambda$buildMenuCard$7$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 0

    .line 755
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    return-void
.end method

.method synthetic lambda$buildMenuCard$8$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 0

    .line 760
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 761
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->startSelectionModeFromMenu()V

    .line 762
    return-void
.end method

.method synthetic lambda$buildMenuCard$9$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 1

    .line 764
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 765
    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 766
    return-void
.end method

.method synthetic lambda$cancelPendingConfirmation$29$com-freebuff-screenagent-OverlayService()V
    .locals 1

    .line 1569
    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->resolvePendingConfirm(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    return-void
.end method

.method synthetic lambda$completeSelection$23$com-freebuff-screenagent-OverlayService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 5

    .line 1420
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->selectionBusy:Z

    .line 1421
    new-instance v1, Lcom/freebuff/screenagent/Selection;

    invoke-direct {v1}, Lcom/freebuff/screenagent/Selection;-><init>()V

    .line 1422
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sel-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/freebuff/screenagent/OverlayService;->selectSeq:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    iput v3, p0, Lcom/freebuff/screenagent/OverlayService;->selectSeq:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/freebuff/screenagent/Selection;->id:Ljava/lang/String;

    .line 1423
    iput-object p1, v1, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    .line 1424
    const/16 p1, 0x24

    invoke-static {p2, p1}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/freebuff/screenagent/Selection;->title:Ljava/lang/String;

    .line 1425
    iput-object p3, v1, Lcom/freebuff/screenagent/Selection;->description:Ljava/lang/String;

    .line 1426
    iput-object p4, v1, Lcom/freebuff/screenagent/Selection;->selector:Ljava/lang/String;

    .line 1427
    iput-object p5, v1, Lcom/freebuff/screenagent/Selection;->text:Ljava/lang/String;

    .line 1428
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p6}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object p1, v1, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    .line 1429
    iput-object p7, v1, Lcom/freebuff/screenagent/Selection;->app:Ljava/lang/String;

    .line 1430
    iput-object p8, v1, Lcom/freebuff/screenagent/Selection;->imageDataUrl:Ljava/lang/String;

    .line 1431
    iput-object p9, v1, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    .line 1432
    if-nez p8, :cond_0

    move v0, v4

    :cond_0
    invoke-direct {p0, v1, v0}, Lcom/freebuff/screenagent/OverlayService;->addSelectionAndOpen(Lcom/freebuff/screenagent/Selection;Z)V

    .line 1433
    return-void
.end method

.method synthetic lambda$getSelectionsSnapshot$31$com-freebuff-screenagent-OverlayService([Ljava/lang/Object;)V
    .locals 2

    .line 1667
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v1, 0x0

    aput-object v0, p1, v1

    return-void
.end method

.method synthetic lambda$handleElementSelection$21$com-freebuff-screenagent-OverlayService(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 8

    .line 1359
    const-string v1, "element"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/freebuff/screenagent/OverlayService;->completeSelection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$handleRegionSelection$22$com-freebuff-screenagent-OverlayService(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 8

    .line 1384
    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v1, "region"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/freebuff/screenagent/OverlayService;->completeSelection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$installChatInsetsListener$17$com-freebuff-screenagent-OverlayService(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 992
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz p1, :cond_5

    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    if-nez p1, :cond_0

    goto :goto_2

    .line 994
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_1

    .line 995
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    goto :goto_0

    .line 998
    :cond_1
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p1

    .line 999
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->navBarH:I

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v0, v1

    if-le p1, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 1001
    :goto_0
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatBaseHeight:I

    .line 1002
    if-lez p1, :cond_3

    .line 1003
    iget v0, p0, Lcom/freebuff/screenagent/OverlayService;->screenH:I

    sub-int/2addr v0, p1

    iget p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatTopY:I

    sub-int/2addr v0, p1

    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p1

    sub-int/2addr v0, p1

    .line 1004
    const/high16 p1, 0x43160000    # 150.0f

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result p1

    iget v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatBaseHeight:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1006
    :cond_3
    if-lez v0, :cond_4

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq p1, v0, :cond_4

    .line 1007
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1009
    :try_start_0
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatLp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1012
    goto :goto_1

    .line 1010
    :catchall_0
    move-exception p1

    .line 1011
    const-string v0, "ScreenAgentOverlay"

    const-string v1, "Could not resize the chat panel for the keyboard"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1014
    :cond_4
    :goto_1
    return-object p2

    .line 992
    :cond_5
    :goto_2
    return-object p2
.end method

.method synthetic lambda$new$0$com-freebuff-screenagent-OverlayService()V
    .locals 2

    .line 141
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    if-nez v0, :cond_0

    return-void

    .line 142
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 143
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1, v0}, Lcom/freebuff/screenagent/ChatPanel;->setListening(Z)V

    .line 144
    :cond_1
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v1}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    goto :goto_0

    :cond_2
    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    :goto_0
    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setMode(Lcom/freebuff/screenagent/FloatingButtonView$Mode;)V

    .line 145
    :cond_3
    return-void
.end method

.method synthetic lambda$onStopRequestedUI$33$com-freebuff-screenagent-OverlayService()V
    .locals 4

    .line 1698
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v1, "Stopping\u2026"

    if-eqz v0, :cond_0

    .line 1699
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const/4 v2, 0x1

    const-string v3, "Stopping"

    invoke-virtual {v0, v2, v3}, Lcom/freebuff/screenagent/ChatPanel;->showTyping(ZLjava/lang/String;)V

    .line 1700
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/freebuff/screenagent/ChatPanel;->addLogLine(Ljava/lang/String;Z)V

    .line 1702
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1703
    :cond_1
    return-void
.end method

.method synthetic lambda$onTaskEndedUI$34$com-freebuff-screenagent-OverlayService()V
    .locals 3

    .line 1708
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->listeningTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1709
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 1710
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v1, :cond_0

    .line 1711
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1, v0}, Lcom/freebuff/screenagent/ChatPanel;->setListening(Z)V

    .line 1712
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lcom/freebuff/screenagent/ChatPanel;->showTyping(ZLjava/lang/String;)V

    .line 1713
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const/16 v2, 0xf

    invoke-virtual {v1, v0, v0, v2}, Lcom/freebuff/screenagent/ChatPanel;->setBusy(ZII)V

    .line 1715
    :cond_0
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    sget-object v2, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->IDLE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    invoke-virtual {v1, v2}, Lcom/freebuff/screenagent/FloatingButtonView;->setMode(Lcom/freebuff/screenagent/FloatingButtonView$Mode;)V

    .line 1716
    :cond_1
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 1717
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 1718
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 1719
    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1720
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->isLogVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1721
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-static {p0}, Lcom/freebuff/screenagent/LocalLog;->formatAll(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/ChatPanel;->setLogText(Ljava/lang/String;)V

    .line 1723
    :cond_2
    return-void
.end method

.method synthetic lambda$onTaskStartedUI$32$com-freebuff-screenagent-OverlayService(Ljava/lang/String;)V
    .locals 3

    .line 1678
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->listeningTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1679
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->listeningPulse:Z

    .line 1680
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1, v0}, Lcom/freebuff/screenagent/ChatPanel;->setListening(Z)V

    .line 1681
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1}, Lcom/freebuff/screenagent/ChatPanel;->clearInput()V

    .line 1682
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v1, p1}, Lcom/freebuff/screenagent/ChatPanel;->addUserMessage(Ljava/lang/String;)V

    .line 1683
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const/16 v1, 0xf

    const/4 v2, 0x1

    invoke-virtual {p1, v2, v0, v1}, Lcom/freebuff/screenagent/ChatPanel;->setBusy(ZII)V

    .line 1684
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string v1, "Looking at the screen"

    invoke-virtual {p1, v2, v1}, Lcom/freebuff/screenagent/ChatPanel;->showTyping(ZLjava/lang/String;)V

    .line 1685
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/Ui;->hideKeyboard(Landroid/view/View;)V

    .line 1686
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 1687
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->fab:Lcom/freebuff/screenagent/FloatingButtonView;

    sget-object v1, Lcom/freebuff/screenagent/FloatingButtonView$Mode;->ACTIVE:Lcom/freebuff/screenagent/FloatingButtonView$Mode;

    invoke-virtual {p1, v1}, Lcom/freebuff/screenagent/FloatingButtonView;->setMode(Lcom/freebuff/screenagent/FloatingButtonView$Mode;)V

    .line 1688
    :cond_0
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz p1, :cond_1

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    .line 1689
    :cond_1
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->ensureHudInternal()V

    .line 1690
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    const-string v0, "Agent active \u00b7 Starting\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1691
    :cond_2
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    const-string v0, "Preparing the screen\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1692
    :cond_3
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 1693
    return-void
.end method

.method synthetic lambda$openChatInternal$15$com-freebuff-screenagent-OverlayService()V
    .locals 1

    .line 935
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->focusInput()V

    .line 936
    :cond_0
    return-void
.end method

.method synthetic lambda$openChatInternal$16$com-freebuff-screenagent-OverlayService()V
    .locals 1

    .line 978
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->focusInput()V

    .line 979
    :cond_0
    return-void
.end method

.method synthetic lambda$openChatWithSystemError$18$com-freebuff-screenagent-OverlayService(Ljava/lang/String;)V
    .locals 1

    .line 1038
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->clearListeningStateInternal()V

    .line 1039
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/ChatPanel;->addErrorMessage(Ljava/lang/String;)V

    .line 1040
    :cond_0
    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1041
    return-void
.end method

.method synthetic lambda$openMenu$5$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 0

    .line 671
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    return-void
.end method

.method synthetic lambda$openMenu$6$com-freebuff-screenagent-OverlayService()Z
    .locals 1

    .line 673
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 674
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$postUi$2$com-freebuff-screenagent-OverlayService(Ljava/lang/Runnable;)V
    .locals 1

    .line 358
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 359
    :cond_0
    return-void
.end method

.method synthetic lambda$requestConfirmation$28$com-freebuff-screenagent-OverlayService(Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)V
    .locals 0

    .line 1554
    invoke-direct {p0, p1, p2, p3}, Lcom/freebuff/screenagent/OverlayService;->showConfirmInternal(Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)V

    return-void
.end method

.method synthetic lambda$runOnMainSync$3$com-freebuff-screenagent-OverlayService(Ljava/lang/Runnable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    .line 371
    :try_start_0
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    :cond_0
    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 374
    nop

    .line 375
    return-void

    .line 373
    :catchall_0
    move-exception p1

    invoke-virtual {p2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 374
    throw p1
.end method

.method synthetic lambda$setupCapture$19$com-freebuff-screenagent-OverlayService(Lcom/freebuff/screenagent/ScreenCaptureManager;)V
    .locals 7

    .line 1136
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    if-eq v0, p1, :cond_0

    goto :goto_0

    .line 1137
    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->captureManager:Lcom/freebuff/screenagent/ScreenCaptureManager;

    .line 1138
    const/4 p1, 0x0

    sput-boolean p1, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    .line 1139
    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Settings;->setCaptureReady(Landroid/content/Context;Z)V

    .line 1140
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 1141
    const-string p1, "Screen capture stopped. Allow screen capture again to keep it on."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    move-object v0, p0

    const-string v1, ""

    const/4 v2, 0x0

    const-string v3, "capture"

    const-string v4, "Screen capture stopped by Android. Task keeps running; actions that need a screenshot may fail. Allow screen capture again."

    const-string v5, "error"

    const-string v6, ""

    invoke-static/range {v0 .. v6}, Lcom/freebuff/screenagent/LocalLog;->add(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1143
    :cond_1
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->launchCaptureRequest()V

    return-void

    .line 1136
    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$setupCapture$20$com-freebuff-screenagent-OverlayService(Lcom/freebuff/screenagent/ScreenCaptureManager;)V
    .locals 2

    .line 1135
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda13;-><init>(Lcom/freebuff/screenagent/OverlayService;Lcom/freebuff/screenagent/ScreenCaptureManager;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$setupFloatingButton$4$com-freebuff-screenagent-OverlayService(Landroid/view/View;)V
    .locals 0

    .line 489
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->onFabTapped()V

    return-void
.end method

.method synthetic lambda$showConfirmInternal$30$com-freebuff-screenagent-OverlayService()Z
    .locals 1

    .line 1586
    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->resolvePendingConfirm(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    .line 1587
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$startHudPulse$14$com-freebuff-screenagent-OverlayService(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 909
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudStatusDot:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudStatusDot:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 910
    :cond_0
    return-void
.end method

.method synthetic lambda$takeScreenshotAttachment$25$com-freebuff-screenagent-OverlayService(Ljava/lang/String;IILandroid/graphics/Bitmap;)V
    .locals 6

    .line 1521
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->attachFab()V

    .line 1522
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    if-lez p2, :cond_5

    if-gtz p3, :cond_0

    goto/16 :goto_4

    .line 1527
    :cond_0
    invoke-static {}, Lcom/freebuff/screenagent/AgentAccessibilityService;->get()Lcom/freebuff/screenagent/AgentAccessibilityService;

    move-result-object v1

    .line 1528
    const-string v2, ""

    if-nez v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->foregroundPackage()Ljava/lang/String;

    move-result-object v1

    .line 1529
    :goto_0
    new-instance v3, Lcom/freebuff/screenagent/Selection;

    invoke-direct {v3}, Lcom/freebuff/screenagent/Selection;-><init>()V

    .line 1530
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sel-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/freebuff/screenagent/OverlayService;->selectSeq:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lcom/freebuff/screenagent/OverlayService;->selectSeq:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/freebuff/screenagent/Selection;->id:Ljava/lang/String;

    .line 1531
    const-string v4, "screenshot"

    iput-object v4, v3, Lcom/freebuff/screenagent/Selection;->kind:Ljava/lang/String;

    .line 1532
    const-string v4, "Screenshot"

    iput-object v4, v3, Lcom/freebuff/screenagent/Selection;->title:Ljava/lang/String;

    .line 1533
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Full screen "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\u00d7"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " on "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v5, v1

    goto :goto_2

    :cond_3
    :goto_1
    const-string v5, "the device"

    :goto_2
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/freebuff/screenagent/Selection;->description:Ljava/lang/String;

    .line 1534
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4, v0, v0, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v4, v3, Lcom/freebuff/screenagent/Selection;->bounds:Landroid/graphics/Rect;

    .line 1535
    if-nez v1, :cond_4

    goto :goto_3

    :cond_4
    move-object v2, v1

    :goto_3
    iput-object v2, v3, Lcom/freebuff/screenagent/Selection;->app:Ljava/lang/String;

    .line 1536
    iput-object p1, v3, Lcom/freebuff/screenagent/Selection;->imageDataUrl:Ljava/lang/String;

    .line 1537
    iput-object p4, v3, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    .line 1538
    invoke-direct {p0, v3, v0}, Lcom/freebuff/screenagent/OverlayService;->addSelectionAndOpen(Lcom/freebuff/screenagent/Selection;Z)V

    .line 1539
    return-void

    .line 1523
    :cond_5
    :goto_4
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    const-string p2, "Screen capture failed or is off. Allow screen capture in Screen Agent and try again."

    invoke-virtual {p1, p2}, Lcom/freebuff/screenagent/ChatPanel;->addErrorMessage(Ljava/lang/String;)V

    .line 1524
    :cond_6
    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 1525
    return-void
.end method

.method synthetic lambda$takeScreenshotAttachment$26$com-freebuff-screenagent-OverlayService()V
    .locals 13

    .line 1496
    nop

    .line 1497
    nop

    .line 1498
    nop

    .line 1499
    nop

    .line 1500
    nop

    .line 1502
    const-wide/16 v0, 0xfa

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-static {v0, v1}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 1503
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->captureRedactedBitmap()Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1504
    if-eqz v0, :cond_0

    .line 1505
    :try_start_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1506
    :try_start_2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 1507
    const/16 v4, 0x48

    const v5, 0x927c0

    const/16 v6, 0x500

    invoke-static {v0, v6, v4, v5}, Lcom/freebuff/screenagent/Images;->toDataUrl(Landroid/graphics/Bitmap;III)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1508
    const/high16 v5, 0x42c00000    # 96.0f

    :try_start_3
    invoke-static {p0, v5}, Lcom/freebuff/screenagent/Ui;->dpi(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v5}, Lcom/freebuff/screenagent/Images;->makeThumbnail(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move v12, v3

    move v3, v1

    move v1, v12

    goto :goto_1

    .line 1510
    :catchall_0
    move-exception v5

    goto :goto_0

    :catchall_1
    move-exception v5

    move-object v4, v2

    :goto_0
    move v12, v3

    move v3, v1

    move v1, v12

    goto :goto_4

    :catchall_2
    move-exception v5

    move-object v4, v2

    goto :goto_3

    .line 1504
    :cond_0
    move-object v4, v2

    move v1, v3

    .line 1513
    :goto_1
    if-eqz v0, :cond_1

    if-eq v0, v2, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_1

    :goto_2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1516
    :cond_1
    move v10, v1

    move-object v11, v2

    move v9, v3

    move-object v8, v4

    goto :goto_5

    .line 1510
    :catchall_3
    move-exception v5

    move-object v0, v2

    move-object v4, v0

    :goto_3
    move v1, v3

    .line 1511
    :goto_4
    :try_start_4
    const-string v6, "ScreenAgentOverlay"

    const-string v7, "Screenshot capture failed"

    invoke-static {v6, v7, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1513
    if-eqz v0, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_2

    .line 1517
    :goto_5
    nop

    .line 1518
    nop

    .line 1519
    nop

    .line 1520
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;

    move-object v6, v0

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda36;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;IILandroid/graphics/Bitmap;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1540
    return-void

    .line 1513
    :catchall_4
    move-exception v1

    if-eqz v0, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1514
    :cond_2
    throw v1
.end method

.method synthetic lambda$uiAddAssistant$39$com-freebuff-screenagent-OverlayService(Ljava/lang/String;)V
    .locals 1

    .line 1756
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/ChatPanel;->addAssistantMessage(Ljava/lang/String;)V

    .line 1757
    :cond_0
    return-void
.end method

.method synthetic lambda$uiAddErrorMessage$40$com-freebuff-screenagent-OverlayService(Ljava/lang/String;)V
    .locals 1

    .line 1762
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/ChatPanel;->addErrorMessage(Ljava/lang/String;)V

    .line 1763
    :cond_0
    return-void
.end method

.method synthetic lambda$uiAddLog$38$com-freebuff-screenagent-OverlayService(Ljava/lang/String;Z)V
    .locals 1

    .line 1748
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-nez v0, :cond_0

    return-void

    .line 1749
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1, p2}, Lcom/freebuff/screenagent/ChatPanel;->addLogLine(Ljava/lang/String;Z)V

    .line 1750
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/ChatPanel;->isLogVisible()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-static {p0}, Lcom/freebuff/screenagent/LocalLog;->formatAll(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/freebuff/screenagent/ChatPanel;->setLogText(Ljava/lang/String;)V

    .line 1751
    :cond_1
    return-void
.end method

.method synthetic lambda$uiAddSystemMessage$41$com-freebuff-screenagent-OverlayService(Ljava/lang/String;)V
    .locals 1

    .line 1768
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1}, Lcom/freebuff/screenagent/ChatPanel;->addSystemMessage(Ljava/lang/String;)V

    .line 1769
    :cond_0
    return-void
.end method

.method synthetic lambda$uiSetBusy$36$com-freebuff-screenagent-OverlayService(ZII)V
    .locals 1

    .line 1734
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0, p1, p2, p3}, Lcom/freebuff/screenagent/ChatPanel;->setBusy(ZII)V

    .line 1735
    :cond_0
    return-void
.end method

.method synthetic lambda$uiSetTyping$35$com-freebuff-screenagent-OverlayService(ZLjava/lang/String;)V
    .locals 1

    .line 1728
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, ""

    :goto_0
    invoke-virtual {v0, p1, p2}, Lcom/freebuff/screenagent/ChatPanel;->showTyping(ZLjava/lang/String;)V

    .line 1729
    :cond_1
    return-void
.end method

.method synthetic lambda$uiUpdateHud$37$com-freebuff-screenagent-OverlayService(IILjava/lang/String;)V
    .locals 3

    .line 1740
    iget-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->ensureHudInternal()V

    .line 1741
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->hudTitle:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Agent active \u00b7 Step "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    if-lez p2, :cond_hud_nomax

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    :cond_hud_nomax
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1742
    :cond_1
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudLine:Landroid/widget/TextView;

    if-nez p3, :cond_2

    const-string p3, ""

    :cond_2
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1743
    :cond_3
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 289
    const/4 p1, 0x0

    return-object p1
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 327
    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 328
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    if-eqz p1, :cond_0

    return-void

    .line 329
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateMetrics()V

    .line 330
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    if-eqz p1, :cond_1

    .line 331
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->clampFabX(I)I

    move-result v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 332
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->fabLp:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->clampFabY(I)I

    move-result v0

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 333
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateFabLayout()V

    .line 335
    :cond_1
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->menuVisible:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 336
    :cond_2
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-eqz p1, :cond_3

    .line 338
    :try_start_0
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    invoke-virtual {v0}, Lcom/freebuff/screenagent/ChatPanel;->getView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 341
    goto :goto_0

    .line 339
    :catchall_0
    move-exception p1

    .line 342
    :goto_0
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    .line 343
    invoke-direct {p0, p1, p1}, Lcom/freebuff/screenagent/OverlayService;->openChatInternal(ZZ)V

    .line 345
    :cond_3
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->hudVisible:Z

    if-eqz p1, :cond_4

    .line 346
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 347
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {p1}, Lcom/freebuff/screenagent/AgentRunner;->isActive()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->chatVisible:Z

    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->ensureHudInternal()V

    .line 349
    :cond_4
    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 229
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 230
    const/4 v0, 0x1

    sput-boolean v0, Lcom/freebuff/screenagent/OverlayService;->running:Z

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    .line 232
    sput-boolean v0, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    .line 233
    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Settings;->setCaptureReady(Landroid/content/Context;Z)V

    .line 235
    const-string v1, "window"

    invoke-virtual {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->wm:Landroid/view/WindowManager;

    .line 236
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    .line 237
    new-instance v1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda21;

    invoke-direct {v1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda21;-><init>()V

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->worker:Ljava/util/concurrent/ExecutorService;

    .line 242
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->updateMetrics()V

    .line 243
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->createNotificationChannel()V

    .line 244
    invoke-direct {p0, v0, v0}, Lcom/freebuff/screenagent/OverlayService;->ensureForeground(ZZ)V

    .line 246
    new-instance v0, Lcom/freebuff/screenagent/ChatPanel;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->chatListener:Lcom/freebuff/screenagent/ChatPanel$Listener;

    invoke-direct {v0, p0, v1}, Lcom/freebuff/screenagent/ChatPanel;-><init>(Landroid/content/Context;Lcom/freebuff/screenagent/ChatPanel$Listener;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->chatPanel:Lcom/freebuff/screenagent/ChatPanel;

    .line 247
    new-instance v0, Lcom/freebuff/screenagent/AgentRunner;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/AgentRunner;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    .line 248
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->setupFloatingButton()V

    .line 250
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 251
    const-string v0, "Overlay permission is missing."

    invoke-static {p0, v0}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 252
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->stopSelf()V

    .line 253
    return-void

    .line 255
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->attachFab()V

    .line 256
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .line 294
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/freebuff/screenagent/OverlayService;->destroyed:Z

    .line 295
    const/4 v1, 0x0

    sput-boolean v1, Lcom/freebuff/screenagent/OverlayService;->running:Z

    .line 296
    sput-boolean v1, Lcom/freebuff/screenagent/OverlayService;->captureActiveStatic:Z

    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->updateWakeLock(Z)V

    .line 297
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->mainHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 299
    sget-object v2, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-direct {p0, v2}, Lcom/freebuff/screenagent/OverlayService;->resolvePendingConfirm(Lcom/freebuff/screenagent/ConfirmCard$Decision;)V

    .line 300
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    invoke-virtual {v2}, Lcom/freebuff/screenagent/AgentRunner;->shutdown()V

    .line 301
    :cond_0
    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->worker:Ljava/util/concurrent/ExecutorService;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/freebuff/screenagent/OverlayService;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 303
    :cond_1
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeSelectionWindowOnly()V

    .line 304
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->closeMenuInternal()V

    .line 305
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->removeHudInternal()V

    .line 306
    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/OverlayService;->closeChatInternal(Z)V

    .line 307
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->detachFab()V

    .line 308
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->releaseCaptureInternal()V

    .line 309
    invoke-static {p0, v1}, Lcom/freebuff/screenagent/Settings;->setCaptureReady(Landroid/content/Context;Z)V

    .line 311
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/freebuff/screenagent/Selection;

    .line 312
    iget-object v3, v2, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    iget-object v3, v2, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v2, v2, Lcom/freebuff/screenagent/Selection;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 313
    :cond_2
    goto :goto_0

    .line 314
    :cond_3
    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService;->selections:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 317
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 321
    goto :goto_1

    .line 319
    :catchall_0
    move-exception v0

    .line 322
    :goto_1
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 323
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 260
    if-nez p1, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 261
    :goto_0
    const-string p3, "com.freebuff.screenagent.action.STOP_SERVICE"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x2

    if-eqz p3, :cond_1

    .line 262
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->stopSelf()V

    .line 263
    return v0

    .line 265
    :cond_1
    const-string p3, "com.freebuff.screenagent.action.STOP_AGENT"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 266
    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/OverlayService;->runner:Lcom/freebuff/screenagent/AgentRunner;

    const-string p2, "notification Stop button"

    invoke-virtual {p1, p2}, Lcom/freebuff/screenagent/AgentRunner;->stopWithSource(Ljava/lang/String;)V

    .line 267
    :cond_2
    return v0

    .line 269
    :cond_3
    const-string p3, "com.freebuff.screenagent.action.SET_CAPTURE"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 270
    const-string p2, "result_code"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 272
    const-string p3, "data"

    invoke-virtual {p1, p3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 273
    invoke-direct {p0, p2, p1}, Lcom/freebuff/screenagent/OverlayService;->setupCapture(ILandroid/content/Intent;)V

    .line 274
    return v0

    .line 277
    :cond_4
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 278
    const-string p1, "Overlay permission is missing."

    invoke-static {p0, p1}, Lcom/freebuff/screenagent/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 279
    invoke-virtual {p0}, Lcom/freebuff/screenagent/OverlayService;->stopSelf()V

    .line 280
    return v0

    .line 282
    :cond_5
    iget-boolean p1, p0, Lcom/freebuff/screenagent/OverlayService;->fabAttached:Z

    if-nez p1, :cond_6

    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->attachFab()V

    .line 283
    :cond_6
    invoke-direct {p0}, Lcom/freebuff/screenagent/OverlayService;->refreshForeground()V

    .line 284
    return v0
.end method

.method public onStopRequestedUI()V
    .locals 1

    .line 1697
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1704
    return-void
.end method

.method public onTaskEndedUI()V
    .locals 1

    .line 1707
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda1;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1724
    return-void
.end method

.method public onTaskStartedUI(Ljava/lang/String;)V
    .locals 1

    .line 1677
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda32;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1694
    return-void
.end method

.method public openChatWithSystemError(Ljava/lang/String;)V
    .locals 1

    .line 1037
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda33;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1042
    return-void
.end method

.method public requestConfirmation(Lorg/json/JSONObject;Ljava/util/List;)Lcom/freebuff/screenagent/ConfirmCard$Decision;
    .locals 4

    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->autoApprove(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_autoapprove

    sget-object v0, Lcom/freebuff/screenagent/ConfirmCard$Decision;->APPROVE:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    return-object v0

    :cond_autoapprove
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/freebuff/screenagent/ConfirmCard$Decision;"
        }
    .end annotation

    .line 1548
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1549
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v2, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 1550
    new-instance v2, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda27;

    invoke-direct {v2, v1, v0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda27;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/CountDownLatch;)V

    .line 1554
    new-instance v3, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0, p1, p2, v2}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda28;-><init>(Lcom/freebuff/screenagent/OverlayService;Lorg/json/JSONObject;Ljava/util/List;Lcom/freebuff/screenagent/ConfirmCard$Callback;)V

    invoke-direct {p0, v3}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1556
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v2, v3, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1557
    new-instance p1, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda29;

    invoke-direct {p1, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda29;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1558
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 1563
    :cond_0
    nop

    .line 1564
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;

    .line 1565
    if-nez p1, :cond_1

    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->DENY:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    :cond_1
    return-object p1

    .line 1560
    :catch_0
    move-exception p1

    .line 1561
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 1562
    sget-object p1, Lcom/freebuff/screenagent/ConfirmCard$Decision;->STOP:Lcom/freebuff/screenagent/ConfirmCard$Decision;

    return-object p1
.end method

.method public restoreOverlaysAfterAction()V
    .locals 1

    .line 1092
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda20;-><init>(Lcom/freebuff/screenagent/OverlayService;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->runOnMainSync(Ljava/lang/Runnable;)V

    .line 1093
    return-void
.end method

.method public settingsSnapshot()Lcom/freebuff/screenagent/Settings$Snapshot;
    .locals 1

    .line 1654
    invoke-static {p0}, Lcom/freebuff/screenagent/Settings;->snapshot(Landroid/content/Context;)Lcom/freebuff/screenagent/Settings$Snapshot;

    move-result-object v0

    return-object v0
.end method

.method public uiAddAssistant(Ljava/lang/String;)V
    .locals 1

    .line 1755
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda34;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1758
    return-void
.end method

.method public uiAddErrorMessage(Ljava/lang/String;)V
    .locals 1

    .line 1761
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda30;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1764
    return-void
.end method

.method public uiAddLog(Ljava/lang/String;Z)V
    .locals 1

    .line 1747
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1, p2}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;Z)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1752
    return-void
.end method

.method public uiAddSystemMessage(Ljava/lang/String;)V
    .locals 1

    .line 1767
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda41;-><init>(Lcom/freebuff/screenagent/OverlayService;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1770
    return-void
.end method

.method public uiSetBusy(ZII)V
    .locals 1

    .line 1733
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda26;-><init>(Lcom/freebuff/screenagent/OverlayService;ZII)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1736
    return-void
.end method

.method public uiSetTyping(ZLjava/lang/String;)V
    .locals 1

    .line 1727
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1, p2}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda22;-><init>(Lcom/freebuff/screenagent/OverlayService;ZLjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1730
    return-void
.end method

.method public uiUpdateHud(IILjava/lang/String;)V
    .locals 1

    .line 1739
    new-instance v0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda39;-><init>(Lcom/freebuff/screenagent/OverlayService;IILjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/OverlayService;->postUi(Ljava/lang/Runnable;)V

    .line 1744
    return-void
.end method
