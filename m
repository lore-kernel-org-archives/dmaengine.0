Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024413;
	b=XAn2LVK/aEy59J15HFdW+ZfZz1dlv+uzQoxV4GQ4asUAoZ2epRUEJ7SNEY/UKRRDxjaQ
	 oDAuV2qWOVKffzLxoIlxGmUfZtMBtdHz1xaCRS54G+hzTeoMKp49uW2wySeYP/muB+aXk
	 rRx9Yby1UpAQXtQEDxr9PH9OBO2I6/HGSx8Xg6T4KpJe36FJ5BI4omiu/VbFvDF5NKIM3
	 cdemfVC25QGEG47BOkOdiQuax6g5kzbgv0VOx8uFR7+E28OPwQNImqA5IGNxc4ddwtQ1J
	 VH5BJOYUb9wirh33dEmeX+vPrz1XGbRbmd36uFbSrxY/RJ+UIveMGXE2TWaXsvfknBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W32r8uijEjcNBLhVO1XGv8cAzAviuppbIGq7n5QeZ6w=;
	b=c/RQbDk/3Txb5G/EM3UR1ZkuKc133RAag8bf5dhtEYWAO/Cak7XghO807x09IY0A5PgO
	 j4k7KN4lvR/M9DIh0HRF/Pntpz8yCrVs1+20G7zPmbgDtXMzJ2YD9cuWnCeErPq24X/bU
	 LUC3UZo/3XjWIiSUGY8TNU2Cq4u05k4YxH917pNpa0W8EZnXJwgqkd2Cxg9dD3pqvq+5D
	 BwUU3hAVnGXmmtbPEzPxZG384pMVOszc5A8jU1jhXvVgVy8/tg+Wbjh5FUwyB9DrK0pDI
	 K8gGq88OjlboLffmcii6P6fdhn/EUeIl3tRXZlOC1Tes44iO3a8F36fMVcjzdd4k6mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUpxa2+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6E9606A31A;
	Fri, 11 Dec 2026 21:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUpxa2+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EE661F01563;
	Fri, 11 Dec 2026 21:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024413;
	bh=W32r8uijEjcNBLhVO1XGv8cAzAviuppbIGq7n5QeZ6w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BUpxa2+Rw8VfWmLyp/yEXLvsAuWaP3Xfyyh8JIBCoZf+Ehq5cnbEN1p8SeQp/q3T9
	 3rZnR/osN16nLQLZyPAmsqmhmJr1JNxhON3K6jUo7VPsOEqcx0jZo4MP6nG6iP4YVz
	 LgYT2Sq83WMp4cVNmQHCQESB65SZSufBu1Zo/ZoJTIHWXo5uWSp2SC8cHbnoaReoWe
	 Gwzqs7J0RwmTb9QY/ciYxitq+LnGTXkJJ+F3YLE5Lg6jSya4Yfmf2K7J/x1Xfr/QM2
	 5WWO09AGwZ1WhvESREe9pASk4IY+HH+uyrFsz70+6+KtWzR1OoAGrQ2MLuKRp5UgE7
	 M7s8cFDKtfO0w==
Message-ID: <sashiko-outbox-264636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/14] net: ipa: add hw config describing IPA v2.x
 hardware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-13-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-13-262afa3b27bc@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:26:52 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] net: ipa: missing mem->offset in zip_tbl_info.end for IPA v2.6L
- [High] net: ipa: bam_trans_commit() error path sleeps in atomic
  context
- [High] net: ipa: bam_channel_update() retires RX before
  bam_rx_result_callback()
- [High] net: ipa: bypassable QRTR node check in
  ipa_server_install_filter_rule()
- [High] net: ipa: QMI_DATA_LEN fields declared as u8 cause out-of-field
  access
- [Medium] net: ipa: bam_trans_commit() issues commands before
  committed_id update
- [Medium] net: ipa: v2.x modem RX status_enable forces copy and
  high-order GFP_ATOMIC
- [Medium] net: ipa: ipa_mem_zero_modem() omits IPA_MEM_ZIP during SSR
- [Medium] net: ipa: QMI work cancelled before handle release in
  ipa_qmi_teardown()
- [Medium] net: ipa: init_driver_work left pending on ipa_qmi_setup()
  error
- [Medium] net: ipa: unsynchronized uc_loaded and uc_powered access in
  ipa_uc.c
- [Medium] net: ipa: v2.x AP_MODEM_TX enables unused TX status routed to
  AP_LAN_RX
--

commit d646c7842c4fc65ed95fa77995e7657f40bb11d9
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add hw config describing IPA v2.x hardware

This commit adds hardware configuration data for IPA v2.5 (msm8996) and
IPA v2.6L (msm8953 and related SoCs), binds their device tree compatibles
in ipa_match[], and updates clock, interrupt, pipe-count validation, and
sysfs reporting for IPA v2.x.

> diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/=
ipa_data-v2.5.c
> new file mode 100644
> index 0000000000000..e5adc1f464f46
> --- /dev/null
> +++ b/drivers/net/ipa/data/ipa_data-v2.5.c
> @@ -0,0 +1,265 @@

[ ... ]

> +	[IPA_ENDPOINT_AP_MODEM_TX] =3D {
> +		.ee_id		=3D GSI_EE_AP,
> +		.channel_id	=3D 4,
> +		.endpoint_id	=3D 4,
> +		.channel_name	=3D "ap_modem_tx",
> +		.toward_ipa	=3D true,
> +		.channel =3D {
> +			.tre_count	=3D 256,
> +			.event_count	=3D 256,
> +			.tlv_count	=3D 8,
> +		},
> +		.endpoint	=3D {
> +			.config	=3D {
> +				/* Plain QMAP uplink: only the 4-byte MAP
> +				 * header, no checksum offload.  QMAPv3
> +				 * uplink is not validated on this hardware.
> +				 */
> +				.checksum	=3D false,
> +				.qmap		=3D true,
> +				.status_enable	=3D true,
> +				.tx =3D {
> +					/* The v2.x firmware only supports
> +					 * status generation to the AP LAN
> +					 * consumer (endpoint 2); pointing at
> +					 * MODEM_AP_RX as v3.x data does makes
> +					 * the modem assert "Unsupported" in
> +					 * ipa_dl_prdcr_status_gen_proc on the
> +					 * first uplink packet.
> +					 */
> +					.status_endpoint =3D
> +						IPA_ENDPOINT_AP_LAN_RX,
> +				},
> +			},
> +		},
> +	},

[Severity: Medium]
Does IPA_ENDPOINT_AP_MODEM_TX actually need status_enable set on IPA v2.5
and v2.6L?

With status_enable set and status_endpoint pointing to
IPA_ENDPOINT_AP_LAN_RX, the hardware emits a 32-byte status element to
AP_LAN_RX for every uplink packet routed to MODEM_LAN_RX.  In
ipa_endpoint_status_parse(), ipa_endpoint_status_skip() checks
STATUS_DST_ENDPOINT against endpoint->endpoint_id and discards all of
those uplink status elements, causing continuous wasted BAM DMA traffic,
NAPI parsing work, and order-1 page replenishment churn on AP_LAN_RX.

ipa_endpoint_data_valid_one() permits status_enable =3D false on TX
endpoints, and exceptions still route to AP_LAN_RX via ROUTE_DEF_PIPE.
Unless v2.x firmware strictly requires STATUS_EN=3D1 here, setting
status_enable =3D false in both ipa_data-v2.5.c and ipa_data-v2.6L.c avoids
this overhead.

> +	[IPA_ENDPOINT_AP_MODEM_RX] =3D {
> +		.ee_id		=3D GSI_EE_AP,
> +		.channel_id	=3D 5,
> +		.endpoint_id	=3D 5,
> +		.channel_name	=3D "ap_modem_rx",
> +		.toward_ipa	=3D false,
> +		.channel =3D {
> +			.tre_count	=3D 256,
> +			.event_count	=3D 256,
> +			.tlv_count	=3D 8,
> +		},
> +		.endpoint	=3D {
> +			.config =3D {
> +				/* Plain QMAP downlink: no checksum trailer, so
> +				 * checksum offload stays off.  rmnet
> +				 * deaggregates the QMAP frames it receives.
> +				 */
> +				.checksum	=3D false,
> +				.qmap		=3D true,
> +				.aggregation	=3D false,
> +				/* Parse the packet statuses the IPA prepends
> +				 * on this endpoint.  This is also what lets
> +				 * the tag-process status packets (IPA_COOKIE)
> +				 * be recognized instead of being delivered as
> +				 * 4-byte data frames.
> +				 */
> +				.status_enable	=3D true,
> +				.rx =3D {
> +					/* Large enough for the modem's maximum
> +					 * aggregate (63 * 512 bytes).
> +					 */
> +					.buffer_size	=3D 32768,
> +				},
> +			},
> +		},
> +	},

[Severity: Medium]
Should IPA_ENDPOINT_AP_MODEM_RX avoid the copy path in
ipa_endpoint_status_parse() when aggregation is disabled?

In both ipa_data-v2.5.c and ipa_data-v2.6L.c, setting status_enable =3D true
with buffer_size =3D 32768 routes every downlink aggregate through
ipa_endpoint_status_parse() -> ipa_endpoint_skb_copy() instead of
zero-copy ipa_endpoint_skb_build().  For large QMAP aggregates (up to
32256 bytes), __dev_alloc_skb(len, GFP_ATOMIC) falls back to order-3 or
order-4 GFP_ATOMIC allocations, copies up to 32 KiB in NAPI softirq
context, and immediately frees the DMA page, increasing drop risk under
memory fragmentation.

ipa_endpoint_skb_copy() also adds the unused bytes of that immediately
freed 32 KiB DMA page onto skb->truesize, inflating socket buffer
accounting.

[ ... ]

> +/* Configuration data for an SoC having IPA v2.5 */
> +const struct ipa_data ipa_data_v2_5 =3D {
> +	.version		=3D IPA_VERSION_2_5,

[Severity: Medium]
Can ipa_qmi_teardown() leave ipa->qmi.wan_filters_work (now active on
IPA v2.5) or init_driver_work running after struct ipa is freed?

CPU0                              CPU1
ipa_remove() -> ipa_qmi_teardown()
  cancel_work_sync(&init_driver_work)
  cancel_work_sync(&wan_filters_work)
                                  ipa_server_install_filter_rule()
                                    ipa_qmi_wan_filters_install()
                                      schedule_work(&wan_filters_work)
  qmi_handle_release(&server_handle)
  qmi_handle_release(&client_handle)
  ...
  kfree(ipa)
                                  ipa_qmi_wan_filters_work()
                                    ... <-- use-after-free

ipa_qmi_teardown() in drivers/net/ipa/ipa_qmi.c cancels both work items
before releasing server_handle and client_handle, and qmi_handle_release()
only drains the QMI workqueue, not system_wq.  An incoming filter rule
request (or a NEW_SERVER lookup on client_handle) can re-queue the work
item in that window, causing a use-after-free after kfree(ipa).  Moving
both cancel_work_sync() calls after both qmi_handle_release() calls closes
the race.

> diff --git a/drivers/net/ipa/data/ipa_data-v2.6L.c b/drivers/net/ipa/data=
/ipa_data-v2.6L.c
> new file mode 100644
> index 0000000000000..4d12490e5c0f8
> --- /dev/null
> +++ b/drivers/net/ipa/data/ipa_data-v2.6L.c
> @@ -0,0 +1,264 @@

[ ... ]

> +	{
> +		.id		=3D IPA_MEM_ZIP,
> +		.offset		=3D 0x0510,
> +		.size		=3D 0x0200,
> +		.canary_count	=3D 2,
> +	},

[Severity: High]
Will defining IPA_MEM_ZIP at offset 0x0510 cause init_modem_driver_req()
to send an inverted SRAM range (end < start) to the modem on IPA v2.6L?

drivers/net/ipa/ipa_qmi.c:init_modem_driver_req() {
	...
	mem =3D ipa_mem_find(ipa, IPA_MEM_ZIP);
	if (mem && mem->size) {
		req.zip_tbl_info_valid =3D 1;
		req.zip_tbl_info.start =3D ipa->mem_offset + mem->offset;
		req.zip_tbl_info.end =3D ipa->mem_offset + mem->size - 1;
	}
	...
}

req.zip_tbl_info.end omits mem->offset, so it evaluates to
ipa->mem_offset + 0x01ff instead of req.zip_tbl_info.start + mem->size - 1
(ipa->mem_offset + 0x070f).  On every IPA v2.6L boot, end points into
IPA_MEM_UC_INFO below start, which can cause modem initialization failure
or out-of-region SRAM corruption.

[Severity: Medium]
Should ipa_mem_zero_modem() also re-zero IPA_MEM_ZIP during modem SSR?

ipa_mem_setup() zeroes IPA_MEM_ZIP at initial setup and passes it to the
modem via zip_tbl_info, but ipa_mem_zero_modem() in
drivers/net/ipa/ipa_mem.c only zeroes IPA_MEM_MODEM_HEADER,
IPA_MEM_MODEM_PROC_CTX, and IPA_MEM_MODEM.  After a modem crash on
IPA v2.6L, stale data remains in IPA_MEM_ZIP when the modem restarts.

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 96351e03deb00..3857e298b0899 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c

[ ... ]

> @@ -671,6 +711,14 @@ static int ipa_firmware_load(struct device *dev)
>  }
> =20
>  static const struct of_device_id ipa_match[] =3D {
> +	{
> +		.compatible	=3D "qcom,msm8996-ipa",
> +		.data		=3D &ipa_data_v2_5,
> +	},
> +	{
> +		.compatible	=3D "qcom,msm8953-ipa",
> +		.data		=3D &ipa_data_v2_6L,
> +	},

[Severity: High]
Can the error path in bam_trans_commit() sleep in atomic context now that
IPA v2.5 and v2.6L bind to BAM?

bam_trans_commit() is called from atomic/softirq context on both primary
data paths:

  ipa_start_xmit() -> ipa_endpoint_skb_tx() -> ipa_trans_commit()
    -> bam_trans_commit()
  bam_channel_poll() -> ipa_trans_complete()
    -> ipa_endpoint_trans_complete() -> ipa_endpoint_replenish()
    -> ipa_trans_commit() -> bam_trans_commit()

If dmaengine_prep_slave_single() returns NULL under memory pressure or
dmaengine_submit() fails, bam_trans_commit() jumps to err: and calls
dmaengine_terminate_sync() (which unconditionally calls might_sleep()) and
bam_channel_trans_cancel() (which acquires bam->mutex).  This causes
sleeping-while-atomic bugs and potential deadlocks, while also mutating
trans_info->pending_id with NAPI active and leaking BQL TX byte accounting
for previously queued transactions.

[Severity: High]
Can bam_channel_update() retire a BAM RX transaction before
bam_rx_result_callback() adjusts trans->len or sets trans->cancelled?

CPU0 (NAPI)                       CPU1 (hardirq / tasklet)
                                  bam_dma_irq()
                                    bam_chan_process_done_locked()
                                      vchan_cookie_complete()
                                        dma_cookie_complete(&vd->tx)
                                        tasklet_schedule(&vc->task)
bam_channel_poll()
  bam_channel_update()
    dma_async_is_tx_complete()
      -> DMA_COMPLETE
    ipa_trans_move_complete()
  ipa_endpoint_trans_complete()
    uses unadjusted trans->len    <-- stale length / unzeroed data
  ipa_trans_free() / replenish
                                  vchan_complete()
                                    bam_rx_result_callback()
                                      trans->len -=3D residue
                                        <-- corrupts reused trans

vchan_cookie_complete() marks the DMA cookie complete before vc->task
runs, so bam_tx_status() immediately returns DMA_COMPLETE.  If
bam_channel_poll() retires the transaction before bam_rx_result_callback()
executes, ipa_endpoint_trans_complete() passes the full unadjusted RX
buffer (up to 32704 bytes) to status parsing or skb building, and the
delayed callback then corrupts trans->len or trans->cancelled on the
recycled ring slot.

[Severity: Medium]
Does bam_trans_commit() issue command descriptors before advancing
trans_info->committed_id?

CPU0                              CPU1
bam_trans_commit()
  for_each_sg(...)
    dma_async_issue_pending()
                                  bam_trans_callback()
                                    bam_channel_poll()
                                      bam_channel_update()
                                        pending_id =3D=3D committed_id
                                          <-- returns early
                                      napi_complete()
  trans->len =3D byte_count
  ipa_trans_move_pending(trans)

On the command channel, bam_trans_commit() calls dma_async_issue_pending()
inside the for_each_sg loop, before initializing trans->len and calling
ipa_trans_move_pending(trans).  If completion runs in that window,
bam_channel_update() returns early without retiring the command and no
further interrupt arrives, causing ipa_trans_commit_wait() to time out
with -ETIMEDOUT.

[Severity: Medium]
Does the error path in ipa_qmi_setup() leave ipa_qmi->init_driver_work
pending after releasing client_handle?

ipa_qmi_setup() calls qmi_add_lookup(&ipa_qmi->client_handle, ...) before
initializing and registering server_handle.  If either server_handle call
fails after a matching service notification has already caused
ipa_client_new_server() to schedule init_driver_work, the unwind path
releases and zeroes client_handle without calling
cancel_work_sync(&ipa_qmi->init_driver_work), allowing init_driver_work to
use-after-free struct ipa once ipa_probe() frees it at err_kfree_ipa.

[Severity: High]
Can an unprivileged local user bypass the QRTR node check in
ipa_server_install_filter_rule() and overwrite the IPA filter tables?

Any unprivileged local user in init_net can open an AF_QIPCRTR socket and
register IPA_MODEM_SERVICE_SVC_ID (0x31), version 1, instance 2 via
QRTR_TYPE_NEW_SERVER.  Because ipa_client_new_server() in
drivers/net/ipa/ipa_qmi.c does not reject local-node announcements
(svc->node =3D=3D qmi->sq.sq_node), it overwrites ipa_qmi->modem_sq.sq_node
with the local host node ID.

ipa_server_install_filter_rule() then only checks
sq->sq_node !=3D modem_sq.sq_node, so a subsequent
IPA_QMI_INSTALL_FILTER_RULE message from the local socket passes
validation and installs attacker-controlled IPv4/IPv6 uplink filter rules
into hardware, disrupting or redirecting cellular traffic for the system.
Rejecting svc->node =3D=3D qmi->sq.sq_node in ipa_client_new_server() (and
checking sq->sq_node =3D=3D qmi->sq.sq_node and
modem_sq.sq_family =3D=3D AF_QIPCRTR in the server handler) would prevent t=
his.

[Severity: High]
Will the u8 length fields used with QMI_DATA_LEN in
drivers/net/ipa/ipa_qmi_msg.h cause 4-byte out-of-field accesses and break
QMI filter installation on IPA v2.x?

qmi_encode() and qmi_decode() in drivers/soc/qcom/qmi_encdec.c
unconditionally copy sizeof(u32) bytes to or from every QMI_DATA_LEN
field, using elem_size only for the wire length prefix.  In ipa_qmi_msg.h,
filter_spec_list_len (struct ipa_install_fltr_rule_req),
filter_handle_list_len (struct ipa_install_fltr_rule_rsp), and
filter_index_list_len (struct ipa_fltr_installed_notif_req) are all u8, so
4-byte accesses spill into the first array element.

In ipa_server_filter_notif(), filter_index_list[0].filter_handle is always
1 for non-empty lists, so qmi_encode() reads (1 << 16) | count > 64 and
unconditionally fails with -EINVAL; ipa_server_install_filter_rule() fails
the same way whenever the first filter_spec_identifier has a non-zero low
byte.  Declaring all three fields as u32 while setting
.elem_size =3D sizeof(u8) in their ipa_qmi_msg.c descriptors fixes the
layout mismatch.

[Severity: Medium]
Can unsynchronized access to ipa->uc_loaded and ipa->uc_powered in
drivers/net/ipa/ipa_uc.c underflow or leak the runtime PM reference?

CPU0 (probe)                      CPU1 (IRQ thread)
ipa_setup()
  ipa_uc_check_ready()
    ipa_uc_response_hdlr()
      if (ipa->uc_loaded) -> false
                                  ipa_isr_thread()
                                    ipa_uc_response_hdlr()
                                      if (ipa->uc_loaded) -> false
                                      pm_runtime_put_autosuspend(dev)
                                      ipa->uc_loaded =3D true
      pm_runtime_put_autosuspend(dev)  <-- double put / PM underflow
      ipa->uc_loaded =3D true

ipa_config() enables IPA_IRQ_UC_1 and registers the modem SSR notifier
(which calls ipa_uc_power()) before ipa_setup() calls
ipa_uc_check_ready().  Without serialization around ipa->uc_loaded and
ipa->uc_powered, ipa_uc_check_ready() and ipa_isr_thread() can both drop
the single proxy PM reference and call ipa_qmi_signal_uc_loaded() twice.
Conversely, if ipa_uc_response_hdlr() runs while ipa_uc_power() is between
pm_runtime_get_sync() and setting ipa->uc_powered =3D true, the PM reference
is leaked until driver removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D13
