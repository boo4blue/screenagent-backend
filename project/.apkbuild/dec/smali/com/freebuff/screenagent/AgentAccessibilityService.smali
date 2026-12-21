.class public Lcom/freebuff/screenagent/AgentAccessibilityService;
.super Landroid/accessibilityservice/AccessibilityService;
.source "AgentAccessibilityService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;,
        Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenAgentA11y"

.field private static volatile instance:Lcom/freebuff/screenagent/AgentAccessibilityService;


# instance fields
.field private final mainHandler:Landroid/os/Handler;

.field private final snapshots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$32NvHCl4fKtUeFYMC_4-FbtG2oQ(Lcom/freebuff/screenagent/AgentAccessibilityService;)Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->observeInternal()Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QMubtCowjVHGpC58n3J4xObavS0(Lcom/freebuff/screenagent/AgentAccessibilityService;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->sensitiveBoundsInternal()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Landroid/accessibilityservice/AccessibilityService;-><init>()V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->mainHandler:Landroid/os/Handler;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->snapshots:Ljava/util/Map;

    return-void
.end method

.method private clamp(FFF)F
    .locals 0

    .line 931
    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method private clampPoint(FF)[F
    .locals 5

    .line 935
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 936
    const/4 v1, 0x0

    aget v2, v0, v1

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v2, v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 937
    const/4 v4, 0x1

    aget v0, v0, v4

    int-to-float v0, v0

    sub-float/2addr v0, v3

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 938
    const/4 v3, 0x0

    invoke-direct {p0, p1, v3, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result p1

    invoke-direct {p0, p2, v3, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result p2

    const/4 v0, 0x2

    new-array v0, v0, [F

    aput p1, v0, v1

    aput p2, v0, v4

    return-object v0
.end method

.method private clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 3

    .line 722
    nop

    .line 723
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    const/4 v2, 0x0

    if-ge v0, v1, :cond_2

    if-eqz p1, :cond_2

    .line 725
    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    return-object p1

    .line 728
    :cond_0
    nop

    .line 731
    :try_start_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 734
    goto :goto_1

    .line 732
    :catchall_0
    move-exception p1

    .line 733
    move-object p1, v2

    .line 735
    :goto_1
    if-nez p1, :cond_1

    goto :goto_2

    .line 736
    :cond_1
    nop

    .line 723
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 726
    :catchall_1
    move-exception p1

    .line 727
    return-object v2

    .line 738
    :cond_2
    :goto_2
    return-object v2
.end method

.method private static descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 0

    .line 365
    :try_start_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 366
    :catchall_0
    move-exception p0

    .line 367
    const-string p0, ""

    return-object p0
.end method

.method private dispatchAndWait(Landroid/accessibilityservice/GestureDescription;J)Z
    .locals 5

    .line 1004
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 1005
    const-string p1, "ScreenAgentA11y"

    const-string p2, "Gesture requested on the main thread; refusing to block."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1006
    return v2

    .line 1008
    :cond_0
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1009
    new-array v1, v1, [Z

    aput-boolean v2, v1, v2

    .line 1010
    iget-object v3, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->mainHandler:Landroid/os/Handler;

    new-instance v4, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1, v1, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda1;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Landroid/accessibilityservice/GestureDescription;[ZLjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1032
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p2, p3, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_1

    return v2

    .line 1036
    :cond_1
    nop

    .line 1037
    aget-boolean p1, v1, v2

    return p1

    .line 1033
    :catch_0
    move-exception p1

    .line 1034
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 1035
    return v2
.end method

.method private findFocusInternal()Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 5

    .line 1050
    nop

    .line 1051
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->targetWindows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 1054
    :try_start_0
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1057
    goto :goto_1

    .line 1055
    :catchall_0
    move-exception v3

    .line 1056
    move-object v3, v1

    .line 1058
    :goto_1
    if-nez v3, :cond_0

    goto :goto_0

    .line 1061
    :cond_0
    const/4 v4, 0x1

    :try_start_1
    invoke-virtual {v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1064
    goto :goto_2

    .line 1062
    :catchall_1
    move-exception v3

    .line 1063
    move-object v3, v1

    .line 1065
    :goto_2
    if-nez v3, :cond_1

    goto :goto_0

    .line 1067
    :cond_1
    :try_start_2
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v4, :cond_2

    return-object v3

    .line 1070
    :cond_2
    goto :goto_3

    .line 1068
    :catchall_2
    move-exception v4

    .line 1071
    :goto_3
    if-nez v2, :cond_3

    move-object v2, v3

    .line 1072
    :cond_3
    goto :goto_0

    .line 1073
    :cond_4
    return-object v2
.end method

.method private findTargetInternal(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;
    .locals 12

    .line 561
    if-nez p1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 562
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p1, "target is empty."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1

    .line 565
    :cond_1
    const-string v1, "bounds:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_5

    .line 566
    const/4 p1, 0x7

    invoke-virtual {v0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 567
    array-length v0, p1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const-string p1, "bounds target must be bounds:left,top,right,bottom."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1

    .line 569
    :cond_2
    :try_start_0
    new-instance v0, Landroid/graphics/Rect;

    aget-object v1, p1, v3

    .line 570
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v3, p1, v4

    .line 571
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x2

    aget-object v5, p1, v5

    .line 572
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    aget-object p1, p1, v2

    .line 573
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-direct {v0, v1, v3, v5, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 574
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    if-lez p1, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-gtz p1, :cond_3

    goto :goto_1

    .line 575
    :cond_3
    new-instance p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    invoke-direct {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;-><init>()V

    .line 576
    iput-boolean v4, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->ok:Z

    .line 577
    iput-object v0, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    .line 578
    const-string v0, "selected region"

    iput-object v0, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->label:Ljava/lang/String;

    .line 579
    return-object p1

    .line 574
    :cond_4
    :goto_1
    const-string p1, "bounds target is empty."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 580
    :catch_0
    move-exception p1

    .line 581
    const-string p1, "bounds target must use whole pixel numbers."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1

    .line 585
    :cond_5
    nop

    .line 586
    const-string v1, "el-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 587
    iget-object v1, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->snapshots:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;

    .line 588
    if-nez v1, :cond_6

    .line 589
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Element "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " is not in the latest observation. Call see first, or tap by coordinates."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1

    .line 588
    :cond_6
    move-object v7, v1

    goto :goto_2

    .line 586
    :cond_7
    const/4 v1, 0x0

    move-object v7, v1

    .line 593
    :goto_2
    nop

    .line 594
    nop

    .line 595
    const-string v1, "text"

    if-nez v7, :cond_c

    .line 596
    const-string v5, "text:"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x5

    if-eqz v5, :cond_8

    .line 597
    nop

    .line 598
    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 599
    :cond_8
    const-string v5, "desc:"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 600
    nop

    .line 601
    invoke-virtual {v0, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "desc"

    goto :goto_3

    .line 602
    :cond_9
    const-string v5, "id:"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 603
    nop

    .line 604
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "id"

    .line 606
    :cond_a
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    const-string p1, "target is empty after the prefix."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1

    :cond_b
    move-object v9, v0

    move-object v8, v1

    goto :goto_4

    .line 595
    :cond_c
    move-object v9, v0

    move-object v8, v1

    .line 609
    :goto_4
    nop

    .line 610
    nop

    .line 611
    nop

    .line 612
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 613
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 615
    new-instance v1, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;

    move-object v5, v1

    move-object v6, p0

    move-object v11, v0

    invoke-direct/range {v5 .. v11}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->walkWindows(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V

    .line 706
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 707
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "No element matched target \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-static {p1, v1}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\"."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1

    .line 709
    :cond_d
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;

    .line 710
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;

    .line 711
    iget v2, v1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->score:I

    iget v3, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->score:I

    if-le v2, v3, :cond_e

    move-object p1, v1

    .line 712
    :cond_e
    goto :goto_5

    .line 713
    :cond_f
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;-><init>()V

    .line 714
    iput-boolean v4, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->ok:Z

    .line 715
    iget-object v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->bounds:Landroid/graphics/Rect;

    iput-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->bounds:Landroid/graphics/Rect;

    .line 716
    iget-boolean v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->sensitive:Z

    iput-boolean v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->sensitive:Z

    .line 717
    iget-boolean v1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->sensitive:Z

    if-eqz v1, :cond_10

    const-string p1, "Password field"

    goto :goto_6

    :cond_10
    iget-object p1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;->label:Ljava/lang/String;

    const/16 v1, 0x50

    invoke-static {p1, v1}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    :goto_6
    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->label:Ljava/lang/String;

    .line 718
    return-object v0
.end method

.method public static get()Lcom/freebuff/screenagent/AgentAccessibilityService;
    .locals 1

    .line 50
    sget-object v0, Lcom/freebuff/screenagent/AgentAccessibilityService;->instance:Lcom/freebuff/screenagent/AgentAccessibilityService;

    return-object v0
.end method

.method private static hintOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 0

    .line 373
    :try_start_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getHintText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 374
    :catchall_0
    move-exception p0

    .line 375
    const-string p0, ""

    return-object p0
.end method

.method public static isReady()Z
    .locals 1

    .line 54
    sget-object v0, Lcom/freebuff/screenagent/AgentAccessibilityService;->instance:Lcom/freebuff/screenagent/AgentAccessibilityService;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isSensitiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z
    .locals 7

    .line 396
    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return v0

    .line 399
    :cond_0
    goto :goto_0

    .line 397
    :catchall_0
    move-exception v1

    .line 400
    :goto_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 401
    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->hintOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v2

    .line 402
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 405
    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 408
    goto :goto_1

    .line 406
    :catchall_1
    move-exception v5

    .line 407
    move v5, v4

    .line 409
    :goto_1
    const-string v6, " "

    if-eqz v5, :cond_1

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 411
    invoke-static {p1}, Lcom/freebuff/screenagent/Redactor;->isSensitiveLabel(Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 417
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 420
    goto :goto_2

    .line 418
    :catchall_2
    move-exception p1

    .line 419
    move p1, v4

    .line 421
    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/freebuff/screenagent/Redactor;->isSensitiveLabel(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-nez p1, :cond_2

    .line 422
    const-string p1, "edit"

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "textinput"

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    goto :goto_3

    :cond_3
    move v0, v4

    .line 421
    :goto_3
    return v0
.end method

.method static synthetic lambda$onMain$0([Ljava/lang/Object;Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    .line 242
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;->run()Ljava/lang/Object;

    move-result-object p1

    aput-object p1, p0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 246
    :goto_0
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 247
    goto :goto_1

    .line 243
    :catchall_0
    move-exception p0

    .line 244
    :try_start_1
    aput-object p0, p2, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 248
    :goto_1
    return-void

    .line 246
    :catchall_1
    move-exception p0

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 247
    throw p0
.end method

.method static synthetic lambda$targetWindows$1(Landroid/view/accessibility/AccessibilityWindowInfo;Landroid/view/accessibility/AccessibilityWindowInfo;)I
    .locals 0

    .line 293
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getLayer()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityWindowInfo;->getLayer()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private nodeAtInternal(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;
    .locals 12

    .line 755
    const-string v0, " "

    const-string v1, ""

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 756
    new-instance v3, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, p1, p2, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda5;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;IILjava/util/List;)V

    invoke-direct {p0, v3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->walkWindows(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V

    .line 782
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    return-object p2

    .line 784
    :cond_0
    nop

    .line 785
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v2, p2

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;

    .line 786
    if-nez v2, :cond_1

    .line 787
    goto :goto_1

    .line 788
    :cond_1
    iget-wide v4, v3, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->area:J

    iget-wide v6, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->area:J

    cmp-long v4, v4, v6

    if-gez v4, :cond_2

    .line 789
    goto :goto_1

    .line 790
    :cond_2
    iget-wide v4, v3, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->area:J

    iget-wide v6, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->area:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_3

    iget v4, v3, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->depth:I

    iget v5, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->depth:I

    if-lt v4, v5, :cond_3

    .line 791
    nop

    .line 793
    :goto_1
    move-object v2, v3

    :cond_3
    goto :goto_0

    .line 794
    :cond_4
    if-nez v2, :cond_5

    return-object p2

    .line 796
    :cond_5
    iget-boolean p1, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->sensitive:Z

    .line 797
    nop

    .line 798
    nop

    .line 800
    const/4 v3, 0x0

    :try_start_0
    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 801
    :try_start_1
    iget-object v5, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 804
    goto :goto_3

    .line 802
    :catchall_0
    move-exception v5

    goto :goto_2

    :catchall_1
    move-exception v4

    move v4, v3

    :goto_2
    move v5, v3

    .line 805
    :goto_3
    iget-object v6, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->text:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_6

    iget-object v6, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->desc:Ljava/lang/String;

    goto :goto_4

    :cond_6
    iget-object v6, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->text:Ljava/lang/String;

    .line 807
    :goto_4
    iget-object v7, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->parentOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 808
    move v8, v3

    :goto_5
    const/4 v9, 0x4

    if-ge v8, v9, :cond_d

    if-eqz v7, :cond_d

    .line 810
    :try_start_2
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_7

    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v9

    if-eqz v9, :cond_8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 811
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->hintOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 810
    invoke-static {v9}, Lcom/freebuff/screenagent/Redactor;->isSensitiveLabel(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 812
    :cond_7
    move p1, v10

    .line 814
    :cond_8
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v9

    if-eqz v9, :cond_9

    move v4, v10

    .line 815
    :cond_9
    invoke-virtual {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v9, :cond_a

    move v5, v10

    .line 818
    :cond_a
    goto :goto_6

    .line 816
    :catchall_2
    move-exception v9

    .line 819
    :goto_6
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_c

    .line 820
    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 821
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 822
    :cond_b
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_c

    if-nez p1, :cond_c

    move-object v6, v9

    .line 824
    :cond_c
    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->parentOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v7

    .line 808
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_5

    .line 827
    :cond_d
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;-><init>()V

    .line 828
    new-instance v7, Landroid/graphics/Rect;

    iget-object v8, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->bounds:Landroid/graphics/Rect;

    invoke-direct {v7, v8}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v7, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    .line 829
    iput-boolean p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->sensitive:Z

    .line 830
    iget-object v7, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->className:Ljava/lang/String;

    iput-object v7, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->className:Ljava/lang/String;

    .line 831
    iget-object v7, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->className:Ljava/lang/String;

    invoke-static {v7}, Lcom/freebuff/screenagent/AgentAccessibilityService;->roleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->role:Ljava/lang/String;

    .line 832
    iget-object v7, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->viewId:Ljava/lang/String;

    const/16 v8, 0xc8

    invoke-static {v7, v8}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->viewId:Ljava/lang/String;

    .line 833
    iget-object v7, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->window:Landroid/view/accessibility/AccessibilityWindowInfo;

    if-nez v7, :cond_e

    goto :goto_7

    :cond_e
    iget-object p2, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->window:Landroid/view/accessibility/AccessibilityWindowInfo;

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityWindowInfo;->getTitle()Ljava/lang/CharSequence;

    move-result-object p2

    :goto_7
    invoke-static {p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->windowTitle:Ljava/lang/String;

    .line 834
    nop

    .line 836
    :try_start_3
    iget-object p2, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->node:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-static {p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 839
    goto :goto_8

    .line 837
    :catchall_3
    move-exception p2

    move-object p2, v1

    .line 840
    :goto_8
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_10

    .line 841
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->targetWindows()Ljava/util/List;

    move-result-object v7

    .line 842
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_10

    .line 844
    :try_start_4
    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityWindowInfo;

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v3

    .line 845
    if-eqz v3, :cond_f

    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 848
    :cond_f
    goto :goto_9

    .line 846
    :catchall_4
    move-exception v3

    .line 851
    :cond_10
    :goto_9
    iput-object p2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->packageName:Ljava/lang/String;

    .line 852
    iput-boolean v4, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->clickable:Z

    .line 853
    iput-boolean v5, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->editable:Z

    .line 855
    if-eqz p1, :cond_11

    .line 856
    const-string p1, "Password field"

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    .line 857
    iput-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->text:Ljava/lang/String;

    .line 858
    iput-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->desc:Ljava/lang/String;

    goto :goto_a

    .line 860
    :cond_11
    const/16 p1, 0x50

    invoke-static {v6, p1}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->label:Ljava/lang/String;

    .line 861
    iget-object p1, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->text:Ljava/lang/String;

    const/16 p2, 0x12c

    invoke-static {p1, p2}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->text:Ljava/lang/String;

    .line 862
    iget-object p1, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;->desc:Ljava/lang/String;

    invoke-static {p1, v8}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->desc:Ljava/lang/String;

    .line 865
    :goto_a
    iget-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->viewId:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_12

    .line 866
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "id:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->viewId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->selector:Ljava/lang/String;

    goto/16 :goto_b

    .line 867
    :cond_12
    iget-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->desc:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/16 p2, 0x3c

    if-nez p1, :cond_13

    .line 868
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "desc:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->desc:Ljava/lang/String;

    invoke-static {v1, p2}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->selector:Ljava/lang/String;

    goto :goto_b

    .line 869
    :cond_13
    iget-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->text:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_14

    .line 870
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "text:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->text:Ljava/lang/String;

    invoke-static {v1, p2}, Lcom/freebuff/screenagent/Ui;->truncate(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->selector:Ljava/lang/String;

    goto :goto_b

    .line 872
    :cond_14
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "bounds:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->bounds:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;->selector:Ljava/lang/String;

    .line 874
    :goto_b
    return-object v0
.end method

.method private observeInternal()Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;
    .locals 14

    .line 441
    new-instance v6, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    invoke-direct {v6}, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;-><init>()V

    .line 442
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 443
    const/4 v7, 0x0

    aget v1, v0, v7

    iput v1, v6, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->width:I

    .line 444
    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, v6, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->height:I

    .line 445
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->snapshots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 447
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->targetWindows()Ljava/util/List;

    move-result-object v0

    .line 448
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v6

    .line 451
    :cond_0
    :try_start_0
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityWindowInfo;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 452
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->app:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    :cond_1
    goto :goto_0

    .line 453
    :catchall_0
    move-exception v1

    .line 457
    :goto_0
    filled-new-array {v7}, [I

    move-result-object v8

    .line 458
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 459
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 461
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 462
    aget v0, v8, v7

    const/16 v1, 0x8c

    if-lt v0, v1, :cond_2

    goto :goto_2

    .line 463
    :cond_2
    new-instance v13, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;

    move-object v0, v13

    move-object v1, p0

    move-object v2, v8

    move-object v3, v6

    move-object v4, v10

    move-object v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda8;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;[ILcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;Ljava/util/Set;Ljava/lang/StringBuilder;)V

    invoke-direct {p0, v12, v13}, Lcom/freebuff/screenagent/AgentAccessibilityService;->walkWindow(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V

    .line 545
    goto :goto_1

    .line 547
    :cond_3
    :goto_2
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x1770

    if-le v0, v1, :cond_4

    invoke-virtual {v9, v7, v1}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, v6, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->visibleText:Ljava/lang/String;

    .line 548
    return-object v6
.end method

.method private onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask<",
            "TT;>;J)TT;"
        }
    .end annotation

    .line 236
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-interface {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;->run()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 237
    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 238
    new-array v2, v0, [Ljava/lang/Throwable;

    .line 239
    new-instance v3, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v3, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 240
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->mainHandler:Landroid/os/Handler;

    new-instance v4, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;

    invoke-direct {v4, v1, p1, v2, v3}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda6;-><init>([Ljava/lang/Object;Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;[Ljava/lang/Throwable;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 250
    const/4 p1, 0x0

    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, p2, p3, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p3, "ScreenAgentA11y"

    if-nez p2, :cond_1

    .line 251
    :try_start_1
    const-string p2, "Main-thread task timed out"

    invoke-static {p3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 252
    return-object p1

    .line 257
    :cond_1
    nop

    .line 258
    const/4 p2, 0x0

    aget-object v0, v2, p2

    if-eqz v0, :cond_2

    .line 259
    const-string v0, "Main-thread task failed"

    aget-object p2, v2, p2

    invoke-static {p3, v0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 260
    return-object p1

    .line 262
    :cond_2
    aget-object p1, v1, p2

    .line 263
    return-object p1

    .line 254
    :catch_0
    move-exception p2

    .line 255
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->interrupt()V

    .line 256
    return-object p1
.end method

.method private static parentOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    .line 743
    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getParent()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v0

    .line 744
    :catchall_0
    move-exception p0

    .line 745
    return-object v0
.end method

.method private performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 1

    .line 1175
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalAction(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1178
    goto :goto_0

    .line 1176
    :catchall_0
    move-exception p1

    .line 1177
    const/4 p1, 0x0

    .line 1179
    :goto_0
    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Pressed "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Android blocked the "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " key."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method private pressEnterInternal()Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 2

    .line 1155
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_0

    .line 1156
    const-string v0, "Enter needs Android 11 or newer."

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v0

    return-object v0

    .line 1158
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->findFocusInternal()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 1159
    if-nez v0, :cond_1

    .line 1160
    const-string v0, "No focused text field or button can receive Enter."

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v0

    return-object v0

    .line 1164
    :cond_1
    :try_start_0
    sget-object v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_IME_ENTER:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1167
    goto :goto_0

    .line 1165
    :catchall_0
    move-exception v0

    .line 1166
    const/4 v0, 0x0

    .line 1168
    :goto_0
    if-nez v0, :cond_2

    const-string v0, "The focused field did not accept Enter."

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v0

    return-object v0

    .line 1169
    :cond_2
    const-string v0, "Pressed Enter."

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object v0

    return-object v0
.end method

.method private pressKeyInternal(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 8

    .line 1124
    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1125
    :goto_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_1
    goto/16 :goto_1

    :sswitch_0
    const-string v1, "quick settings"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xb

    goto/16 :goto_2

    :sswitch_1
    const-string v1, "notifications"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x9

    goto/16 :goto_2

    :sswitch_2
    const-string v1, "app switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto/16 :goto_2

    :sswitch_3
    const-string v1, "recents"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v2

    goto/16 :goto_2

    :sswitch_4
    const-string v1, "powerdialog"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xc

    goto/16 :goto_2

    :sswitch_5
    const-string v1, "enter"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    goto :goto_2

    :sswitch_6
    const-string v1, "home"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v3

    goto :goto_2

    :sswitch_7
    const-string v1, "back"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v6

    goto :goto_2

    :sswitch_8
    const-string v1, "esc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v4

    goto :goto_2

    :sswitch_9
    const-string v1, "return"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v7

    goto :goto_2

    :sswitch_a
    const-string v1, "escape"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v5

    goto :goto_2

    :sswitch_b
    const-string v1, "quicksettings"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xa

    goto :goto_2

    :sswitch_c
    const-string v1, "appswitch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    goto :goto_2

    :sswitch_d
    const-string v1, "power dialog"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0xd

    goto :goto_2

    :goto_1
    const/4 v0, -0x1

    :goto_2
    const/16 v1, 0x1f

    packed-switch v0, :pswitch_data_0

    .line 1150
    const-string p1, "This key is not supported on Android. Supported keys: Enter, Back, Escape, Home, Recents, Notifications, QuickSettings, PowerDialog."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1147
    :pswitch_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_2

    invoke-direct {p0, v2, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1148
    :cond_2
    const-string p1, "The power dialog needs Android 12 or newer."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1143
    :pswitch_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_3

    invoke-direct {p0, v3, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1144
    :cond_3
    const-string p1, "Quick Settings needs Android 12 or newer."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1140
    :pswitch_2
    invoke-direct {p0, v4, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1138
    :pswitch_3
    invoke-direct {p0, v5, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1134
    :pswitch_4
    invoke-direct {p0, v6, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1132
    :pswitch_5
    invoke-direct {p0, v7, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->performGlobalActionSafe(ILjava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1128
    :pswitch_6
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->pressEnterInternal()Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7653633d -> :sswitch_d
        -0x6fd8ab6b -> :sswitch_c
        -0x5ba85af0 -> :sswitch_b
        -0x4d237f7f -> :sswitch_a
        -0x37b1c2d0 -> :sswitch_9
        0x18975 -> :sswitch_8
        0x2e04e7 -> :sswitch_7
        0x30f4df -> :sswitch_6
        0x5c306d8 -> :sswitch_5
        0x36acee8d -> :sswitch_4
        0x40828578 -> :sswitch_3
        0x480b2e13 -> :sswitch_2
        0x4bd694e8 -> :sswitch_1
        0x69d8d0f6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static roleOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 380
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 381
    :cond_0
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 382
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 383
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 384
    const-string v0, "edittext"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "autocompletetextview"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "textinputedittext"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 385
    :cond_2
    const-string v0, "button"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    .line 386
    :cond_3
    const-string v0, "image"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object v0

    .line 387
    :cond_4
    const-string v0, "textview"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "text"

    return-object p0

    .line 388
    :cond_5
    const-string v0, "checkbox"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "toggle"

    if-nez v0, :cond_a

    const-string v0, "switch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_1

    .line 389
    :cond_6
    const-string v0, "webview"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-object v0

    .line 390
    :cond_7
    const-string v0, "scrollview"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "recyclerview"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "listview"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_0

    .line 391
    :cond_8
    return-object p0

    .line 390
    :cond_9
    :goto_0
    const-string p0, "scroll"

    return-object p0

    .line 388
    :cond_a
    :goto_1
    return-object v1

    .line 384
    :cond_b
    :goto_2
    const-string p0, "input"

    return-object p0

    .line 380
    :cond_c
    :goto_3
    const-string p0, "view"

    return-object p0
.end method

.method private static safe(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 0

    .line 352
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private sensitiveBoundsInternal()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 884
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 885
    new-instance v1, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Ljava/util/List;)V

    invoke-direct {p0, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->walkWindows(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V

    .line 905
    return-object v0
.end method

.method private targetWindows()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/accessibility/AccessibilityWindowInfo;",
            ">;"
        }
    .end annotation

    .line 267
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 270
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->getWindows()Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 273
    goto :goto_0

    .line 271
    :catchall_0
    move-exception v2

    .line 272
    move-object v2, v1

    .line 274
    :goto_0
    if-nez v2, :cond_0

    return-object v0

    .line 275
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 276
    if-nez v3, :cond_1

    goto :goto_1

    .line 277
    :cond_1
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getType()I

    move-result v4

    .line 278
    const/4 v5, 0x1

    if-eq v4, v5, :cond_2

    const/4 v5, 0x4

    if-eq v4, v5, :cond_2

    .line 280
    goto :goto_1

    .line 284
    :cond_2
    :try_start_1
    invoke-virtual {v3}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 287
    goto :goto_2

    .line 285
    :catchall_1
    move-exception v4

    .line 286
    move-object v4, v1

    .line 288
    :goto_2
    if-nez v4, :cond_3

    goto :goto_1

    .line 289
    :cond_3
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v4

    .line 290
    if-eqz v4, :cond_4

    invoke-virtual {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    .line 291
    :cond_4
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    goto :goto_1

    .line 293
    :cond_5
    new-instance v1, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda10;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 294
    return-object v0
.end method

.method private static textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;
    .locals 0

    .line 357
    :try_start_0
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-static {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 358
    :catchall_0
    move-exception p0

    .line 359
    const-string p0, ""

    return-object p0
.end method

.method private typeTextInternal(Ljava/lang/String;Z)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 4

    .line 1077
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->findFocusInternal()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 1078
    if-nez v0, :cond_0

    .line 1079
    const-string p1, "No editable text field has focus. Tap the field first, then try typeText again."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1083
    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1086
    goto :goto_0

    .line 1084
    :catchall_0
    move-exception v2

    .line 1085
    move v2, v1

    .line 1087
    :goto_0
    if-nez v2, :cond_1

    .line 1088
    const-string p1, "The focused item is not an editable text field. Tap a text field first."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1090
    :cond_1
    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->isSensitiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1091
    const-string p1, "Typing into password or secret fields is blocked. Ask the user to type it."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1094
    :cond_2
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 1095
    if-nez p1, :cond_3

    const-string p1, ""

    :cond_3
    const-string v3, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    invoke-virtual {v2, v3, p1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 1096
    nop

    .line 1098
    const/high16 p1, 0x200000

    :try_start_1
    invoke-virtual {v0, p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result v3

    .line 1099
    if-nez v3, :cond_4

    .line 1100
    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(I)Z

    .line 1101
    invoke-virtual {v0, p1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v1, p1

    goto :goto_1

    .line 1099
    :cond_4
    move v1, v3

    .line 1105
    :goto_1
    goto :goto_2

    .line 1103
    :catchall_1
    move-exception p1

    .line 1104
    nop

    .line 1106
    :goto_2
    if-nez v1, :cond_5

    const-string p1, "The text field refused the new text."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1108
    :cond_5
    if-eqz p2, :cond_7

    .line 1109
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->pressEnterInternal()Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    .line 1110
    iget-boolean p2, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok:Z

    if-nez p2, :cond_6

    .line 1111
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Text was entered, but Enter could not be pressed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p1, p1, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->error:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1113
    :cond_6
    const-string p1, "Text set and Enter pressed."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1

    .line 1115
    :cond_7
    const-string p1, "Text set."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->ok(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1
.end method

.method private walkWindow(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V
    .locals 11

    .line 300
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 303
    goto :goto_0

    .line 301
    :catchall_0
    move-exception v1

    .line 302
    move-object v1, v0

    .line 304
    :goto_0
    if-nez v1, :cond_0

    return-void

    .line 306
    :cond_0
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    .line 307
    new-instance v3, Ljava/util/ArrayDeque;

    invoke-direct {v3}, Ljava/util/ArrayDeque;-><init>()V

    .line 308
    invoke-virtual {v2, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 309
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 310
    move v4, v1

    .line 312
    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    const/16 v5, 0xa28

    if-ge v4, v5, :cond_6

    .line 313
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 314
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 315
    if-nez v6, :cond_1

    move v6, v1

    goto :goto_2

    :cond_1
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 316
    :goto_2
    add-int/lit8 v4, v4, 0x1

    .line 318
    :try_start_1
    invoke-interface {p2, v5, v6, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;->visit(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 321
    goto :goto_3

    .line 319
    :catchall_1
    move-exception v7

    .line 320
    const-string v8, "ScreenAgentA11y"

    const-string v9, "Node visit failed"

    invoke-static {v8, v9, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 322
    :goto_3
    const/16 v7, 0x28

    if-lt v6, v7, :cond_2

    goto :goto_1

    .line 325
    :cond_2
    :try_start_2
    invoke-virtual {v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChildCount()I

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 328
    goto :goto_4

    .line 326
    :catchall_2
    move-exception v7

    .line 327
    move v7, v1

    .line 329
    :goto_4
    move v8, v1

    :goto_5
    if-ge v8, v7, :cond_5

    const/16 v9, 0x50

    if-ge v8, v9, :cond_5

    .line 330
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->size()I

    move-result v9

    const/16 v10, 0xdac

    if-le v9, v10, :cond_3

    goto :goto_7

    .line 333
    :cond_3
    :try_start_3
    invoke-virtual {v5, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getChild(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 336
    goto :goto_6

    .line 334
    :catchall_3
    move-exception v9

    .line 335
    move-object v9, v0

    .line 337
    :goto_6
    if-eqz v9, :cond_4

    .line 338
    invoke-virtual {v2, v9}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 339
    add-int/lit8 v9, v6, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 329
    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_5

    .line 342
    :cond_5
    :goto_7
    goto :goto_1

    .line 343
    :cond_6
    return-void
.end method

.method private walkWindows(Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V
    .locals 2

    .line 346
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->targetWindows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 347
    invoke-direct {p0, v1, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->walkWindow(Landroid/view/accessibility/AccessibilityWindowInfo;Lcom/freebuff/screenagent/AgentAccessibilityService$NodeVisitor;)V

    .line 348
    goto :goto_0

    .line 349
    :cond_0
    return-void
.end method


# virtual methods
.method public doubleTap(FF)Z
    .locals 10

    .line 963
    invoke-direct {p0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clampPoint(FF)[F

    move-result-object p1

    .line 964
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 965
    const/4 p2, 0x0

    aget v0, p1, p2

    const/4 v2, 0x1

    aget v3, p1, v2

    invoke-virtual {v1, v0, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 966
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 967
    aget p2, p1, p2

    aget p1, p1, v2

    invoke-virtual {v6, p2, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 968
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x37

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 969
    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v0, 0x96

    const-wide/16 v8, 0x37

    move-object v4, p2

    move-object v5, v6

    move-wide v6, v0

    invoke-direct/range {v4 .. v9}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 970
    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 971
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 972
    const-wide/16 v0, 0x9c4

    invoke-direct {p0, p1, v0, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->dispatchAndWait(Landroid/accessibilityservice/GestureDescription;J)Z

    move-result p1

    return p1
.end method

.method public findTarget(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;
    .locals 3

    .line 556
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda7;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v1, 0x1388

    invoke-direct {p0, v0, v1, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    .line 557
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Could not read the screen. Try again."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public foregroundPackage()Ljava/lang/String;
    .locals 3

    .line 909
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda4;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;)V

    const-wide/16 v1, 0x9c4

    invoke-direct {p0, v0, v1, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 923
    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method synthetic lambda$dispatchAndWait$9$com-freebuff-screenagent-AgentAccessibilityService(Landroid/accessibilityservice/GestureDescription;[ZLjava/util/concurrent/CountDownLatch;)V
    .locals 1

    .line 1011
    nop

    .line 1013
    :try_start_0
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$1;

    invoke-direct {v0, p0, p2, p3}, Lcom/freebuff/screenagent/AgentAccessibilityService$1;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;[ZLjava/util/concurrent/CountDownLatch;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->dispatchGesture(Landroid/accessibilityservice/GestureDescription;Landroid/accessibilityservice/AccessibilityService$GestureResultCallback;Landroid/os/Handler;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1028
    goto :goto_0

    .line 1026
    :catchall_0
    move-exception p1

    .line 1027
    const-string p2, "ScreenAgentA11y"

    const-string v0, "dispatchGesture failed"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 1029
    :goto_0
    if-nez p1, :cond_0

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1030
    :cond_0
    return-void
.end method

.method synthetic lambda$findTarget$3$com-freebuff-screenagent-AgentAccessibilityService(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;
    .locals 0

    .line 556
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->findTargetInternal(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$TargetResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$findTargetInternal$4$com-freebuff-screenagent-AgentAccessibilityService(Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 17

    .line 618
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p6

    const/4 v7, 0x0

    :try_start_0
    invoke-virtual/range {p6 .. p6}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 621
    goto :goto_0

    .line 619
    :catchall_0
    move-exception v0

    .line 620
    move v0, v7

    .line 622
    :goto_0
    if-nez v0, :cond_0

    return-void

    .line 624
    :cond_0
    new-instance v8, Landroid/graphics/Rect;

    invoke-direct {v8}, Landroid/graphics/Rect;-><init>()V

    .line 626
    :try_start_1
    invoke-virtual {v6, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 629
    nop

    .line 630
    invoke-virtual {v8}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_2c

    invoke-virtual {v8}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_17

    .line 632
    :cond_1
    invoke-direct {v1, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->isSensitiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v9

    .line 633
    const-string v0, ""

    if-eqz v9, :cond_2

    move-object v10, v0

    goto :goto_1

    :cond_2
    invoke-static/range {p6 .. p6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 634
    :goto_1
    if-eqz v9, :cond_3

    goto :goto_2

    :cond_3
    invoke-static/range {p6 .. p6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_2
    move-object v11, v0

    .line 635
    invoke-virtual/range {p6 .. p6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    .line 636
    invoke-virtual/range {p6 .. p6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    .line 638
    nop

    .line 639
    nop

    .line 641
    const/4 v0, 0x2

    const/4 v14, 0x1

    if-eqz v2, :cond_16

    .line 642
    iget-boolean v3, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->sensitive:Z

    if-eqz v3, :cond_5

    .line 643
    if-eqz v9, :cond_4

    iget-object v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v8, v0}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    .line 644
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_13

    :cond_4
    move v14, v7

    goto/16 :goto_13

    .line 646
    :cond_5
    const/16 v3, 0x12c

    invoke-static {v10, v3}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 647
    const/16 v4, 0xc8

    invoke-static {v11, v4}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 648
    iget-object v5, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    iget-object v5, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    iget-object v5, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_3

    :cond_6
    move v5, v7

    goto :goto_4

    :cond_7
    :goto_3
    move v5, v14

    .line 649
    :goto_4
    iget-object v15, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->desc:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_9

    iget-object v15, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->desc:Ljava/lang/String;

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->desc:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_5

    :cond_8
    move v3, v7

    goto :goto_6

    :cond_9
    :goto_5
    move v3, v14

    .line 650
    :goto_6
    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto :goto_7

    :cond_a
    move v4, v7

    goto :goto_8

    :cond_b
    :goto_7
    move v4, v14

    .line 651
    :goto_8
    iget-object v15, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_d

    iget-object v15, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->desc:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_d

    iget-object v15, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_c

    goto :goto_9

    :cond_c
    move v15, v7

    goto :goto_a

    :cond_d
    :goto_9
    move v15, v14

    .line 652
    :goto_a
    if-nez v15, :cond_f

    iget-object v15, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->className:Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_e

    goto :goto_b

    :cond_e
    move v15, v7

    goto :goto_c

    :cond_f
    :goto_b
    move v15, v14

    .line 653
    :goto_c
    if-eqz v5, :cond_10

    if-eqz v3, :cond_10

    if-eqz v4, :cond_10

    if-eqz v15, :cond_10

    move v3, v14

    goto :goto_d

    :cond_10
    move v3, v7

    .line 654
    :goto_d
    if-eqz v3, :cond_13

    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->viewId:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->desc:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    .line 655
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_11

    iget-object v4, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->text:Ljava/lang/String;

    const-string v5, "[REDACTED]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 656
    :cond_11
    iget-object v3, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->bounds:Landroid/graphics/Rect;

    invoke-static {v8, v3}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v3

    if-nez v3, :cond_14

    iget-object v2, v2, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v8, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    goto :goto_e

    :cond_12
    move v14, v7

    goto :goto_e

    .line 658
    :cond_13
    move v14, v3

    :cond_14
    :goto_e
    if-eqz v14, :cond_15

    move v7, v0

    .line 659
    :cond_15
    goto/16 :goto_13

    .line 660
    :cond_16
    const-string v2, "id"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v15, 0x3

    if-eqz v2, :cond_19

    .line 661
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ":id/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_f

    :cond_17
    move v14, v7

    .line 662
    :cond_18
    :goto_f
    if-eqz v14, :cond_23

    move v7, v15

    goto/16 :goto_13

    .line 663
    :cond_19
    const-string v2, "desc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 664
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v11, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 665
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_10

    :cond_1a
    move v14, v7

    .line 666
    :cond_1b
    :goto_10
    if-eqz v14, :cond_1d

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    move v0, v15

    :cond_1c
    add-int/2addr v7, v0

    .line 667
    :cond_1d
    goto :goto_13

    .line 668
    :cond_1e
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v10, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 669
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v11, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 670
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v12, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 671
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_20

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_20

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_20

    .line 672
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_20

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1f

    goto :goto_11

    :cond_1f
    move v14, v7

    goto :goto_12

    :cond_20
    :goto_11
    nop

    .line 673
    :goto_12
    if-eqz v14, :cond_23

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    :cond_21
    move v0, v15

    :cond_22
    add-int/2addr v7, v0

    .line 675
    :cond_23
    :goto_13
    if-nez v14, :cond_24

    return-void

    .line 677
    :cond_24
    invoke-direct {v1, v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clickableAncestor(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 678
    if-eqz v0, :cond_25

    .line 679
    add-int/lit8 v7, v7, 0x2

    goto :goto_14

    .line 681
    :cond_25
    move-object v0, v6

    .line 683
    :goto_14
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 685
    :try_start_2
    invoke-virtual {v0, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 688
    goto :goto_15

    .line 686
    :catchall_1
    move-exception v0

    .line 687
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v8}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 689
    :goto_15
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_26

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_27

    :cond_26
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2, v8}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 692
    :cond_27
    if-eqz v9, :cond_28

    .line 693
    const-string v10, "Password field"

    goto :goto_16

    .line 694
    :cond_28
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_29

    .line 695
    goto :goto_16

    .line 696
    :cond_29
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 697
    move-object v10, v11

    goto :goto_16

    .line 698
    :cond_2a
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 699
    move-object v10, v12

    goto :goto_16

    .line 701
    :cond_2b
    invoke-static {v13}, Lcom/freebuff/screenagent/AgentAccessibilityService;->roleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 703
    :goto_16
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;

    invoke-direct {v0, v7, v2, v10, v9}, Lcom/freebuff/screenagent/AgentAccessibilityService$Candidate;-><init>(ILandroid/graphics/Rect;Ljava/lang/String;Z)V

    move-object/from16 v2, p5

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 704
    return-void

    .line 630
    :cond_2c
    :goto_17
    return-void

    .line 627
    :catchall_2
    move-exception v0

    .line 628
    return-void
.end method

.method synthetic lambda$foregroundPackage$8$com-freebuff-screenagent-AgentAccessibilityService()Ljava/lang/String;
    .locals 3

    .line 910
    invoke-direct {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->targetWindows()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityWindowInfo;

    .line 912
    :try_start_0
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityWindowInfo;->getRoot()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v1

    .line 913
    if-eqz v1, :cond_0

    .line 914
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 915
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    return-object v1

    .line 919
    :cond_0
    goto :goto_1

    .line 917
    :catchall_0
    move-exception v1

    .line 920
    :goto_1
    goto :goto_0

    .line 921
    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method synthetic lambda$nodeAt$5$com-freebuff-screenagent-AgentAccessibilityService(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;
    .locals 0

    .line 751
    invoke-direct {p0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->nodeAtInternal(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$nodeAtInternal$6$com-freebuff-screenagent-AgentAccessibilityService(IILjava/util/List;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 15

    .line 759
    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v5, p4

    :try_start_0
    invoke-virtual/range {p4 .. p4}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 762
    goto :goto_0

    .line 760
    :catchall_0
    move-exception v0

    .line 761
    const/4 v0, 0x0

    .line 763
    :goto_0
    if-nez v0, :cond_0

    return-void

    .line 764
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 766
    :try_start_1
    invoke-virtual {v5, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 769
    nop

    .line 770
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_6

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-gtz v3, :cond_1

    move-object v13, p0

    goto/16 :goto_4

    .line 771
    :cond_1
    iget v3, v0, Landroid/graphics/Rect;->left:I

    if-lt v1, v3, :cond_5

    iget v3, v0, Landroid/graphics/Rect;->right:I

    if-gt v1, v3, :cond_5

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-lt v2, v1, :cond_5

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    if-le v2, v1, :cond_2

    move-object v13, p0

    goto :goto_3

    .line 773
    :cond_2
    move-object v13, p0

    invoke-direct {p0, v5}, Lcom/freebuff/screenagent/AgentAccessibilityService;->isSensitiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v8

    .line 774
    const-string v1, ""

    if-eqz v8, :cond_3

    move-object v9, v1

    goto :goto_1

    :cond_3
    invoke-static/range {p4 .. p4}, Lcom/freebuff/screenagent/AgentAccessibilityService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    .line 775
    :goto_1
    if-eqz v8, :cond_4

    goto :goto_2

    :cond_4
    invoke-static/range {p4 .. p4}, Lcom/freebuff/screenagent/AgentAccessibilityService;->descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_2
    move-object v10, v1

    .line 776
    invoke-virtual/range {p4 .. p4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    .line 777
    invoke-virtual/range {p4 .. p4}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    .line 778
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-long v3, v3

    mul-long v2, v1, v3

    .line 779
    new-instance v14, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;

    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    move-object v1, v14

    move/from16 v4, p5

    move-object/from16 v5, p4

    move-object/from16 v6, p6

    invoke-direct/range {v1 .. v12}, Lcom/freebuff/screenagent/AgentAccessibilityService$HitCandidate;-><init>(JILandroid/view/accessibility/AccessibilityNodeInfo;Landroid/view/accessibility/AccessibilityWindowInfo;Landroid/graphics/Rect;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v1, p3

    invoke-interface {v1, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 780
    return-void

    .line 771
    :cond_5
    move-object v13, p0

    :goto_3
    return-void

    .line 770
    :cond_6
    move-object v13, p0

    :goto_4
    return-void

    .line 767
    :catchall_1
    move-exception v0

    move-object v13, p0

    .line 768
    return-void
.end method

.method synthetic lambda$observeInternal$2$com-freebuff-screenagent-AgentAccessibilityService([ILcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;Ljava/util/Set;Ljava/lang/StringBuilder;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 17

    .line 464
    move-object/from16 v1, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const/4 v4, 0x0

    aget v0, p1, v4

    const/16 v5, 0x8c

    if-lt v0, v5, :cond_0

    return-void

    .line 467
    :cond_0
    :try_start_0
    invoke-virtual/range {p5 .. p5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 470
    goto :goto_0

    .line 468
    :catchall_0
    move-exception v0

    .line 469
    move v0, v4

    .line 471
    :goto_0
    if-nez v0, :cond_1

    return-void

    .line 473
    :cond_1
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 475
    :try_start_1
    invoke-virtual {v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 478
    nop

    .line 479
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_2

    goto/16 :goto_b

    .line 485
    :cond_2
    :try_start_2
    invoke-virtual/range {p5 .. p5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isClickable()Z

    move-result v0

    .line 486
    invoke-virtual/range {p5 .. p5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v7

    .line 487
    invoke-virtual/range {p5 .. p5}, Landroid/view/accessibility/AccessibilityNodeInfo;->isScrollable()Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 492
    goto :goto_1

    .line 488
    :catchall_1
    move-exception v0

    .line 489
    nop

    .line 490
    nop

    .line 491
    move v0, v4

    move v7, v0

    move v8, v7

    .line 494
    :goto_1
    invoke-direct {v1, v3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->isSensitiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result v16

    .line 495
    const-string v9, ""

    if-eqz v16, :cond_3

    move-object v15, v9

    goto :goto_2

    :cond_3
    invoke-static/range {p5 .. p5}, Lcom/freebuff/screenagent/AgentAccessibilityService;->textOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    move-object v15, v10

    .line 496
    :goto_2
    if-eqz v16, :cond_4

    goto :goto_3

    :cond_4
    invoke-static/range {p5 .. p5}, Lcom/freebuff/screenagent/AgentAccessibilityService;->descOf(Landroid/view/accessibility/AccessibilityNodeInfo;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    :goto_3
    move-object v14, v9

    .line 497
    invoke-virtual/range {p5 .. p5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getViewIdResourceName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xc8

    invoke-static {v9, v10}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    .line 498
    invoke-virtual/range {p5 .. p5}, Landroid/view/accessibility/AccessibilityNodeInfo;->getClassName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->safe(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    .line 500
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v9, 0x1

    if-eqz v3, :cond_6

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    if-nez v0, :cond_6

    if-nez v7, :cond_6

    if-eqz v8, :cond_5

    goto :goto_4

    :cond_5
    move v3, v4

    goto :goto_5

    :cond_6
    :goto_4
    move v3, v9

    .line 502
    :goto_5
    if-nez v3, :cond_7

    return-void

    .line 503
    :cond_7
    aget v3, p1, v4

    if-lt v3, v5, :cond_8

    return-void

    .line 505
    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "el-"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget v5, p1, v4

    add-int/2addr v5, v9

    aput v5, p1, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 506
    const/16 v4, 0x12c

    const-string v5, "[REDACTED]"

    if-eqz v16, :cond_9

    move-object v11, v5

    goto :goto_6

    :cond_9
    invoke-static {v15, v4}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    .line 507
    :goto_6
    if-eqz v16, :cond_a

    move-object v10, v5

    goto :goto_7

    :cond_a
    invoke-static {v14, v10}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    .line 510
    :goto_7
    :try_start_3
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 511
    const-string v9, "id"

    invoke-virtual {v4, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 512
    const-string v9, "role"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object/from16 p6, v5

    :try_start_4
    invoke-static {v13}, Lcom/freebuff/screenagent/AgentAccessibilityService;->roleOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 513
    const-string v5, "text"

    invoke-virtual {v4, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 514
    const-string v5, "desc"

    invoke-virtual {v4, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 515
    const-string v5, "viewId"

    invoke-virtual {v4, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 516
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 517
    iget v9, v6, Landroid/graphics/Rect;->left:I

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 518
    iget v9, v6, Landroid/graphics/Rect;->top:I

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 519
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 520
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v9

    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    .line 521
    const-string v9, "bounds"

    invoke-virtual {v4, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    const-string v5, "clickable"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 523
    const-string v0, "editable"

    invoke-virtual {v4, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 524
    const-string v0, "scrollable"

    invoke-virtual {v4, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 525
    if-eqz v16, :cond_b

    const-string v0, "password"

    const/4 v5, 0x1

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 526
    :cond_b
    move-object/from16 v5, p2

    iget-object v0, v5, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->elements:Lorg/json/JSONArray;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 529
    goto :goto_9

    .line 527
    :catchall_2
    move-exception v0

    goto :goto_8

    :catchall_3
    move-exception v0

    move-object/from16 p6, v5

    .line 528
    :goto_8
    const-string v4, "ScreenAgentA11y"

    const-string v5, "Could not build element JSON"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 531
    :goto_9
    iget-object v0, v1, Lcom/freebuff/screenagent/AgentAccessibilityService;->snapshots:Ljava/util/Map;

    new-instance v4, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;

    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v6}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    move-object v9, v4

    move-object v6, v10

    move-object v10, v11

    move-object v11, v6

    move-object v6, v14

    move-object v14, v5

    move-object v5, v15

    move/from16 v15, v16

    invoke-direct/range {v9 .. v15}, Lcom/freebuff/screenagent/AgentAccessibilityService$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Z)V

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    if-eqz v16, :cond_c

    move-object/from16 v15, p6

    goto :goto_a

    :cond_c
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    move-object v15, v6

    goto :goto_a

    :cond_d
    move-object v15, v5

    .line 534
    :goto_a
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 535
    const/16 v3, 0x12c

    invoke-static {v15, v3}, Lcom/freebuff/screenagent/Redactor;->clean(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 536
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_f

    move-object/from16 v3, p3

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 537
    invoke-virtual/range {p4 .. p4}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_e

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    :cond_e
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 539
    invoke-virtual/range {p4 .. p4}, Ljava/lang/StringBuilder;->length()I

    .line 544
    :cond_f
    return-void

    .line 479
    :cond_10
    :goto_b
    return-void

    .line 476
    :catchall_4
    move-exception v0

    .line 477
    return-void
.end method

.method synthetic lambda$pressKey$11$com-freebuff-screenagent-AgentAccessibilityService(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 0

    .line 1119
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->pressKeyInternal(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$sensitiveBoundsInternal$7$com-freebuff-screenagent-AgentAccessibilityService(Ljava/util/List;Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/accessibility/AccessibilityWindowInfo;)V
    .locals 0

    .line 886
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    const/16 p4, 0x18

    if-lt p3, p4, :cond_0

    return-void

    .line 888
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityNodeInfo;->isVisibleToUser()Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p3, :cond_1

    return-void

    .line 891
    :cond_1
    nop

    .line 892
    invoke-direct {p0, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->isSensitiveNode(Landroid/view/accessibility/AccessibilityNodeInfo;)Z

    move-result p3

    if-nez p3, :cond_2

    return-void

    .line 893
    :cond_2
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    .line 895
    :try_start_1
    invoke-virtual {p2, p3}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 898
    nop

    .line 899
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p2

    if-lez p2, :cond_6

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p2

    if-gtz p2, :cond_3

    goto :goto_1

    .line 900
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/graphics/Rect;

    .line 901
    invoke-virtual {p4, p3}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result p4

    if-eqz p4, :cond_4

    return-void

    .line 902
    :cond_4
    goto :goto_0

    .line 903
    :cond_5
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 904
    return-void

    .line 899
    :cond_6
    :goto_1
    return-void

    .line 896
    :catchall_0
    move-exception p1

    .line 897
    return-void

    .line 889
    :catchall_1
    move-exception p1

    .line 890
    return-void
.end method

.method synthetic lambda$typeText$10$com-freebuff-screenagent-AgentAccessibilityService(Ljava/lang/String;Z)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 0

    .line 1045
    invoke-direct {p0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->typeTextInternal(Ljava/lang/String;Z)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    return-object p1
.end method

.method public longPress(FFJ)Z
    .locals 9

    .line 959
    const-wide/16 v0, 0x2710

    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p3

    const-wide/16 v0, 0x64

    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v8}, Lcom/freebuff/screenagent/AgentAccessibilityService;->stroke(FFFFJ)Z

    move-result p1

    return p1
.end method

.method public nodeAt(II)Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;
    .locals 1

    .line 751
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda11;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;II)V

    const-wide/16 p1, 0xbb8

    invoke-direct {p0, v0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/freebuff/screenagent/AgentAccessibilityService$NodeHit;

    return-object p1
.end method

.method public observe()Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;
    .locals 3

    .line 430
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda9;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;)V

    const-wide/16 v1, 0x2328

    invoke-direct {p0, v0, v1, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    .line 431
    if-nez v0, :cond_0

    .line 432
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;

    invoke-direct {v0}, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;-><init>()V

    .line 433
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v1

    .line 434
    const/4 v2, 0x0

    aget v2, v1, v2

    iput v2, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->width:I

    .line 435
    const/4 v2, 0x1

    aget v1, v1, v2

    iput v1, v0, Lcom/freebuff/screenagent/AgentAccessibilityService$ObservationData;->height:I

    .line 437
    :cond_0
    return-object v0
.end method

.method public onAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    .line 211
    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 226
    const/4 v0, 0x0

    sput-object v0, Lcom/freebuff/screenagent/AgentAccessibilityService;->instance:Lcom/freebuff/screenagent/AgentAccessibilityService;

    .line 227
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->snapshots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 228
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onDestroy()V

    .line 229
    return-void
.end method

.method public onInterrupt()V
    .locals 0

    .line 215
    return-void
.end method

.method protected onServiceConnected()V
    .locals 3

    .line 193
    invoke-super {p0}, Landroid/accessibilityservice/AccessibilityService;->onServiceConnected()V

    .line 194
    sput-object p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->instance:Lcom/freebuff/screenagent/AgentAccessibilityService;

    .line 196
    :try_start_0
    invoke-virtual {p0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->getServiceInfo()Landroid/accessibilityservice/AccessibilityServiceInfo;

    move-result-object v0

    .line 197
    if-eqz v0, :cond_0

    .line 198
    iget v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    or-int/lit8 v1, v1, 0x52

    iput v1, v0, Landroid/accessibilityservice/AccessibilityServiceInfo;->flags:I

    .line 201
    invoke-virtual {p0, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->setServiceInfo(Landroid/accessibilityservice/AccessibilityServiceInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    :cond_0
    goto :goto_0

    .line 203
    :catchall_0
    move-exception v0

    .line 204
    const-string v1, "ScreenAgentA11y"

    const-string v2, "Could not update service info"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    :goto_0
    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    .line 219
    const/4 v0, 0x0

    sput-object v0, Lcom/freebuff/screenagent/AgentAccessibilityService;->instance:Lcom/freebuff/screenagent/AgentAccessibilityService;

    .line 220
    iget-object v0, p0, Lcom/freebuff/screenagent/AgentAccessibilityService;->snapshots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 221
    invoke-super {p0, p1}, Landroid/accessibilityservice/AccessibilityService;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method public pinch(FFF)Z
    .locals 12

    .line 976
    invoke-static {p0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 977
    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    .line 978
    aget v0, v0, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 979
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    .line 980
    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {p0, v3}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3d99999a    # 0.075f

    mul-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 981
    mul-float/2addr p3, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 982
    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    const/4 v4, 0x0

    invoke-direct {p0, p1, v4, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result p1

    .line 983
    sub-float/2addr v0, v2

    invoke-direct {p0, p2, v4, v0}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result p2

    .line 984
    sub-float v0, p1, v3

    invoke-direct {p0, v0, v4, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result v0

    .line 985
    sub-float v2, p1, p3

    invoke-direct {p0, v2, v4, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result v2

    .line 986
    add-float/2addr v3, p1

    invoke-direct {p0, v3, v4, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result v3

    .line 987
    add-float/2addr p1, p3

    invoke-direct {p0, p1, v4, v1}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clamp(FFF)F

    move-result p1

    .line 989
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    .line 990
    invoke-virtual {v5, v0, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 991
    invoke-virtual {v5, v2, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 992
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    .line 993
    invoke-virtual {p3, v3, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 994
    invoke-virtual {p3, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 996
    new-instance p1, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p1}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x1a4

    move-object v4, p2

    invoke-direct/range {v4 .. v9}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 997
    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    new-instance p2, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x1a4

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v6 .. v11}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 998
    invoke-virtual {p1, p2}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p1

    .line 999
    invoke-virtual {p1}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p1

    .line 1000
    const-wide/16 p2, 0xdac

    invoke-direct {p0, p1, p2, p3}, Lcom/freebuff/screenagent/AgentAccessibilityService;->dispatchAndWait(Landroid/accessibilityservice/GestureDescription;J)Z

    move-result p1

    return p1
.end method

.method public pressKey(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 3

    .line 1119
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda13;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Ljava/lang/String;)V

    const-wide/16 v1, 0xdac

    invoke-direct {p0, v0, v1, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    .line 1120
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "The screen did not answer in time."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public sensitiveBounds()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 879
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda12;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;)V

    const-wide/16 v1, 0x1388

    invoke-direct {p0, v0, v1, v2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 880
    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    return-object v0
.end method

.method public stroke(FFFFJ)Z
    .locals 6

    .line 943
    invoke-direct {p0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clampPoint(FF)[F

    move-result-object p1

    .line 944
    invoke-direct {p0, p3, p4}, Lcom/freebuff/screenagent/AgentAccessibilityService;->clampPoint(FF)[F

    move-result-object p2

    .line 945
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 946
    const/4 p3, 0x0

    aget p4, p1, p3

    const/4 v0, 0x1

    aget v2, p1, v0

    invoke-virtual {v1, p4, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 947
    aget p4, p1, p3

    aget v2, p2, p3

    cmpl-float p4, p4, v2

    if-nez p4, :cond_0

    aget p1, p1, v0

    aget p4, p2, v0

    cmpl-float p1, p1, p4

    if-eqz p1, :cond_1

    :cond_0
    aget p1, p2, p3

    aget p2, p2, v0

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 948
    :cond_1
    const-wide/16 p1, 0x2710

    invoke-static {p1, p2, p5, p6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    const-wide/16 p3, 0x1

    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 949
    new-instance p3, Landroid/accessibilityservice/GestureDescription$StrokeDescription;

    const-wide/16 v2, 0x0

    move-object v0, p3

    move-wide v4, p1

    invoke-direct/range {v0 .. v5}, Landroid/accessibilityservice/GestureDescription$StrokeDescription;-><init>(Landroid/graphics/Path;JJ)V

    .line 950
    new-instance p4, Landroid/accessibilityservice/GestureDescription$Builder;

    invoke-direct {p4}, Landroid/accessibilityservice/GestureDescription$Builder;-><init>()V

    invoke-virtual {p4, p3}, Landroid/accessibilityservice/GestureDescription$Builder;->addStroke(Landroid/accessibilityservice/GestureDescription$StrokeDescription;)Landroid/accessibilityservice/GestureDescription$Builder;

    move-result-object p3

    invoke-virtual {p3}, Landroid/accessibilityservice/GestureDescription$Builder;->build()Landroid/accessibilityservice/GestureDescription;

    move-result-object p3

    .line 951
    const-wide/16 p4, 0x9c4

    add-long/2addr p1, p4

    invoke-direct {p0, p3, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->dispatchAndWait(Landroid/accessibilityservice/GestureDescription;J)Z

    move-result p1

    return p1
.end method

.method public tap(FF)Z
    .locals 7

    .line 955
    const-wide/16 v5, 0x37

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p1

    move v4, p2

    invoke-virtual/range {v0 .. v6}, Lcom/freebuff/screenagent/AgentAccessibilityService;->stroke(FFFFJ)Z

    move-result p1

    return p1
.end method

.method public typeText(Ljava/lang/String;Z)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;
    .locals 1

    .line 1045
    new-instance v0, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService$$ExternalSyntheticLambda3;-><init>(Lcom/freebuff/screenagent/AgentAccessibilityService;Ljava/lang/String;Z)V

    const-wide/16 p1, 0x1388

    invoke-direct {p0, v0, p1, p2}, Lcom/freebuff/screenagent/AgentAccessibilityService;->onMain(Lcom/freebuff/screenagent/AgentAccessibilityService$MainTask;J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    .line 1046
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "The screen did not answer in time."

    invoke-static {p1}, Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;->fail(Ljava/lang/String;)Lcom/freebuff/screenagent/AgentAccessibilityService$ActionResult;

    move-result-object p1

    :goto_0
    return-object p1
.end method
