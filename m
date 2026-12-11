Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010087;
	b=zy/318QCED0+bSJdiOfk2YKm5oRmj+IA7yxxmilrSJAzCF+dzAY6+Rkf2aGuteBEootm
	 LY4hNJWA2qK1TZoCYSiP1oOv5SKs7olySs7iBqMIt0TziTn3BGJiOEcoTAc0Z1UW7UZHi
	 ZKQKEKNT89LSGVr9Ocee3+BjVS57OD4uuZEYeRI6uv/IUXdL2Y9xhZhc30mrW3fVmKCsH
	 JGBwQcZh6OYtMMhr+jcxlvHxj+1KVkRceCnKtpK5lEYCuUr0YqUn3u1JIn5U8nRIfAzCV
	 1LBqxK5YSSNTm5NKeyyGKJk76+7/auyBpJmQdXR/Kdy+x6GcXcJZ7etlqJMNpKIe8GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010087;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mL9q7DSJwg/NttTNLTxHKCeoaYVhabbVgUGwnk1CXOs=;
	b=YqW7T1Ufq1aqLAlaYD8YURQlXATY5Uh2nAm7Gh9MhIHwn2d3hizb9BUkwjrdKJMv4ogy
	 KnyVWet4Yh8ZgEtDhxhIMUfi7lmaAJZaW7Bj3zYrkhNIjzSiKrd/baB/+UShuQ4B0N3Ol
	 5n5RdPBIztb6Pbl88srbA1bnhow3kj//ylwpkWpTHsELGSu4fKtdbgIEgyroy6GV0PY50
	 HZ+Dpa3/Lg+Bl4zXJIHSo2iFB9HxsYm0iiwHd+epG/eR0KJiFViV11DRRCHLzWMfhm7Av
	 w+ef4raI208qhUUWjpz2tZumxebcc9PAenq9ahAC+F/R36tNdYtvuajPge5XrAr+gFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ec1OmqKv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.63
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012063.outbound.protection.outlook.com [52.101.43.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8069C606A31D;
	Fri, 11 Dec 2026 17:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8069C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ec1OmqKv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yuBJxRl/ypwDQnC8q+qjaN9o3aqjRDmuyGVO2p7cLFaQh05uMAcE4Ai1309Is3zxFKiOefzHebsBWCXmhZ2l4/ThAdgHpxaSHKGvXSRLWxM483bIcvb+oJd/NgOvjCAfEmAM0XRByFlq1KVwnUS9J6U6grFl3Zr7yAXiQTc9iT6VIlEfS3DKGZ57BtaYTedSFghnEWvSk1GE4wEUfECygumZG59VD3Cj0Y7ADMJZctSHo5ji45CAYNPapWuBz02mqmwcdtzds0Bd5N3MkZv3WQj6Rd4MIjfe6ILWx9SnqyWIgi/BmSZvb73qEElcIv4l9O/UtAHhxY+Pm0CRCUawUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mL9q7DSJwg/NttTNLTxHKCeoaYVhabbVgUGwnk1CXOs=;
 b=OhCbsDKpw2rAUckhtuXcG5mwzxt4Q3S9brKsnP+MCxBsuvfSshbAkdauXYXZ/ThPdNhKfElGxVWS7qCi5D+lf2/IkJV3NNcb3f6ExyZZB8g2ZmUIcTCHyszoTwOs9AV8WxulnkHdHpUITG2MeFSAdO7ArTCJbJwMjdnDKJevofB9U9LMWnLIdTevAdg9+xOZHnDKHc69CAm7JUd84r5TXv5fPuugjU0viicEvLrNcX4DbbYiwGdolOTk1SBo42jvHnohEQPmWdNV4OgDoYBPWtl98TZaxhMfnuy0Awup7EHYyJGB/7XIivt2VpK3aK472d8B8A278Ma18zqejh/+Xg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mL9q7DSJwg/NttTNLTxHKCeoaYVhabbVgUGwnk1CXOs=;
 b=Ec1OmqKv/V6Oxw0Jve3MIYUFLx0l3HxRg8BEMisFIjbs0t3PBLNuxXNfC+BygMC244sKekmXumz8VjfjDPv8lXfH4Z7qTqCNyrn1oQ4dZUfh75LrC8Npzz7X8Nr8ufaOPtvK5Q9TVuNddfkCOcIYgozmuyHVv7pAbT+QxC0t7LY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS0PR12MB6559.namprd12.prod.outlook.com (2603:10b6:8:d1::6) by
 PH7PR12MB9126.namprd12.prod.outlook.com (2603:10b6:510:2f0::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 17:27:59 +0000
Received: from DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46]) by DS0PR12MB6559.namprd12.prod.outlook.com
 ([fe80::3f99:f532:cf6b:ea46%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 17:27:59 +0000
Message-ID: <ae4de5e3-4f75-417b-b5c6-c637d2dacae0@amd.com>
Date: Fri, 11 Dec 2026 22:57:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] dmaengine: ae4dma: initialize queue state before
 requesting IRQs
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Vinod Koul
 <vkoul@kernel.org>, dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>, linux-kernel@vger.kernel.org
References: <20261211091722.553790-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Basavaraj Natikar <bnatikar@amd.com>
In-Reply-To: <20261211091722.553790-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0061.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b8::10) To DS0PR12MB6559.namprd12.prod.outlook.com
 (2603:10b6:8:d1::6)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6559:EE_|PH7PR12MB9126:EE_
X-MS-Office365-Filtering-Correlation-Id: fde4d6f8-8125-4513-b533-08df57ac1a21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|56012099006|261022075727099003|261026140227099003|261028144727099003|261021123027099003|10067099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	AvgqELY73z0iDiQp7iHAEHKOH2ehQ8kcE0dqSLfM3frRi5gm06KmvPaCztFe04GQyf4ErpsxkdfLFfjmf9z8vXu9bb27qMnfL39A658q1uWufGqfa26L3pjHXrKn6LUz+2htF5T4+CInJZPiu/8rPFwyI6obE+Je4tgTudIt34AkoO1QVHike+O09lNS/CK+khZyCRuqXkJJpTnSPKHdHV7HajlBM8GE+cHUX+8gRyi2EuvO3q4VttgND8KfPv/g2OdHdXUM1Q6/7QkjhEjxEf3SfNdMbZ2W2zFktMj10Aq282Rofb8Z/QtLWXrg4/AgzisIXaeQNWYLMXR99vcQHEEwL/xY+Z/xsoOg6bzYlHHe/3emakCPowwymBMCoEoopv3GVJ609xH6F3htqU+ptNFxGdJvxCOu+hYRwel+JFZshmoN4n+r3CZPLrTxybJqU+BeX0PL1+TChF2QIeWYKjYprxCE4hBbl3WJWeF2qAuw+VcVeZRfPyq4//Zu0fNpBizArJsroG0dc2NYdh1lvoseUcQnFM6YHcM5MFk1DhvWHxpaO5Dzgn8VWsXwlvfZBoDXmA02+IZY4VgOJDho5mWo8qTRVosFOme+7eHQzir0GjgdeHSX+/BxJWy56Q1VNJhlPWjLtb3/1hU17hfMLeYkEF/C0DzDrT7JHIOXiEY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR12MB6559.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(56012099006)(261022075727099003)(261026140227099003)(261028144727099003)(261021123027099003)(10067099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dUpzR0w5ZVlSZXFHdUN4azVkMGtXMzVvZE5NWi9QTVNyL1BhRmhLdm5RYWRE?=
 =?utf-8?B?cWF6VjRYMUcrVy9HaTVNY0Yrd3NFa1pvUnhKRC9ESGZFVitLVW1HYmlwMkNq?=
 =?utf-8?B?MUVZbEV4QTdKKytuZWMxbWJJUnczMm9yNFUyVEVwZTBjbisyVW9KRitFMjVr?=
 =?utf-8?B?eXIrc0g2eitzUlpnTHdwTDNMN01iMU1OWEtJSWNoWmNnNFNqQ09wN2hIVXZi?=
 =?utf-8?B?NXNLZEtqdXVQMnc4VEpUbllZTVg0RWRDelJBeTJ3NU05T0Jjd28wSVNYR3V5?=
 =?utf-8?B?QTZ6VkR6d0p5VklPSldjVUtWbTNsbjZGUVFML2VzamJINUU2TGVjL3JNU2NJ?=
 =?utf-8?B?UDdzWUNUZE5sejdQb3VqTFR6VWhKMEtzaWJvdzRhUWRlTXZpRnlDVWUrWU5C?=
 =?utf-8?B?Nk9CRlQ2M2ZhRjZ3THZVMEgwNUJUbTJpNUoycW9WUzF6dk1WWEZpWjVJaHBB?=
 =?utf-8?B?S1V1K2NOaHkvNmdSZ1RmWVdiUXRxM2xKTkxBczJjTlhkb3JFVVIrblgzYTJn?=
 =?utf-8?B?Q3Nybjh3YmQ3UFpUajI3bXBhSEdEdVJTWHJWQklKNDJRclJLZTlRUjNxRWxv?=
 =?utf-8?B?T0xnT3A5ZXorbEN3bDcxTWNiZi82TW1KQ0xjcWloNkMzdjByaFlvWERNb2Rk?=
 =?utf-8?B?NWNNbjJ5dCtSV1dCNlkvWHZXODNXZGdzcXFXOUxUaG16TXdhR3ZJc1Urdjlv?=
 =?utf-8?B?YkZZTWc5MEFzblJBQ05JanE2QXF4cXNhSXNOMU9TTWZ4aTRuaDYzUnc2RVVu?=
 =?utf-8?B?VHplQ2VhMmxqTFhhRkh3WkRkSm5SUGIzN0R3Zi9YRWFzeHlROURZY2NWTThL?=
 =?utf-8?B?RDVNaVhtaWNmdCtSaGlKSWcwdHBocXpNdi9WVW91K0FSdkpuYU14MFJhYXZr?=
 =?utf-8?B?cWRBcnd1aG81ZlptTHZvci9rU1RtcEMwSkJDRk5PNXh5VVR2UVJnK2ErbGor?=
 =?utf-8?B?K1kxbWtzRitSQStaeCthbXFybWtCbmZmVnRIMVJJNjJGdUJzeU9MU1lldXA3?=
 =?utf-8?B?Y1dsTTNXOEoyOGJXYW13a0JHOGViTElTSnNtK1ZFQ1pxdW8rT3JsMTVnQVZT?=
 =?utf-8?B?VWRoYmt6UVAzV2R6VkRqQjhIL3BaZnZVRVRnRnhqMmg5Z0FaU2xIVWlBVFNQ?=
 =?utf-8?B?c0EzOVltY1VCbEZPT1AvTkdHUkhETmRpTnhkMzlsODFnQ1JLTFFteXVpNzY1?=
 =?utf-8?B?Rkpuek5zRUJUVnYrQ0M0TlFUZmhJbUw4V3daYVJZS3Q0RnIvZUIxZTlkeUln?=
 =?utf-8?B?ZTdYenFmaGVEd3prbFZDSnF6bWY2KzFqV1VGbjIvNHBPLzdZeTQweE5rZHZN?=
 =?utf-8?B?aCtqQ2YxM2VVVlQzRnpubndweStDUXJGYUNjbllWOC9UZzRjMXhuYlhmZnIv?=
 =?utf-8?B?MytsY1pnUkZrOFZtNUJBN2FjaHlXUzZ5RDdzV1VWdGc2blhjRjNubkN4RUlL?=
 =?utf-8?B?ajJpeVRwdkh5c2F0cTBOZ1F5WlYwczBqcFBSd3lZdCtyYWVESDdUdnhwQTV1?=
 =?utf-8?B?cDVlWWpDMG1pYVhucWhwRG9aQlBDL2FJMEcwcm1CR3hQa0pUU0ZKRFZDRWF6?=
 =?utf-8?B?WXR1dkZPd1NPM0orbWlDeHVWMkxLL3FEb0hYU210OG1QY3lhd3hvT2VZbjND?=
 =?utf-8?B?Vis5UkZwdFlNbldSY0lHS2VqM2sxY3ZyNVFXdVZidlRsUVVSWWF4TDdUb3J4?=
 =?utf-8?B?S0FGeU9ET0o2ZTRCclVLK2xUUHZhZkVTZUppWUxmNzhsRFFVdWlQeDY4TzZO?=
 =?utf-8?B?ZkNiZUNMQmFDNnRjRm1jY0l6Snp2REtwa213REs5UCtKM3lLVFhEWGdYbXlz?=
 =?utf-8?B?d1JnTzdvWlNMbjBRUjJJN3BPcHFQdm5mL09tVHdjTlVlTkxBeG12NHlqdjA0?=
 =?utf-8?B?YlhkZGVLcFllcFlnaGk1VStCc3hSSDYvSnR6aFZuRjBLWUJYalF6TWJNbjEy?=
 =?utf-8?B?Y2U4VCtMVHJGemZPdjNKTGZOREdIa3c4b2NzSXdlTHdGQ2V2V1ByZ3dDZnVO?=
 =?utf-8?B?TEVNMEJxakpDVnJCZUhQaE9mRncxMUhwOWdHV25ldlVPODBYVGlxUmlTMlcz?=
 =?utf-8?B?czFjdjJhNFFDVUltNitJVWFPQVNYYzdYcTNlSDJBQkhpMXlVS0RNRWxVT1JL?=
 =?utf-8?B?dmlrZTJDRjN2MkgyZTZ5d2J5cWZQZ0E0QkNSWTg3NTRZanJyNWk2TmwzUlR4?=
 =?utf-8?B?bUNUYjdXMnQ5MGFzZzFLSnJ5S1Z5SkJLWjJvN3N5OC9ENGhTY29mMUpMTWVy?=
 =?utf-8?B?VzhjM0UzUTBiTlFzQ2VIWWE3bHpPQUl4SlZBT2JyMU1Ycll3Yk0yWFBQOEJV?=
 =?utf-8?Q?DmhFZK2ltYILttG61t?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fde4d6f8-8125-4513-b533-08df57ac1a21
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6559.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:27:59.5956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eZ5EJACw/Cc0FB49B6M9vgdc1tUnyz/HSsA0++C47NLP28SxKE/Whi8n6Vn+qS+7RNjmeZNKz8U1J7z3gYxq/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9126


On 12/11/2026 2:47 PM, Yuanfu Xie wrote:
> [You don't often get email from yuanfuxie@stu.pku.edu.cn. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> ae4_core_init() requests each queue interrupt before the per-queue wait
> queue, command list and completion are initialized. request_irq() starts
> the line, and ae4_core_irq_handler() unconditionally calls
> wake_up(&ae4cmd_q->q_w), so an interrupt delivered in that window walks a
> zero-initialized wait queue head and dereferences a NULL entry in hardirq
> context.
>
> The controller is not reset and its interrupts are not masked before the
> requests either, so stale status left by kexec or by a previous user of
> the engine reaches the handler immediately.
>
> Initialize the queue state before the interrupt is published.
>
> The crash seen when the injected interrupt arrives during the window:
>
>   BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
>   Read of size 8 at addr 0000000000000000 by task sh/304
>   Call Trace:
>    <IRQ>
>    __wake_up_common+0x62/0x110
>    __wake_up+0x36/0x60
>    ae4_core_irq_handler+0x99/0xb0 [ae4dma]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_edge_irq+0x1a1/0x360
>    </IRQ>
>
> Fixes: 90a30e268d9bd29dac63fece0509f9f8d4835d57 ("dmaengine: ae4dma: Add AMD ae4dma controller driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/dma/amd/ae4dma/ae4dma-dev.c | 9 ++++-----
>   1 file changed, 4 insertions(+), 5 deletions(-)
>
> Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
> out-of-tree and bound to a QEMU edu PCI device through driver_override;
> the MSI vector was injected in the window after devm_request_irq().
> Before the patch the guest reports "BUG: KASAN: null-ptr-deref in
> __wake_up_common+0x62/0x110" with ae4_core_irq_handler() on the stack
> (3/3 runs); with the patch the same injection produces no splat. Builds
> with W=1 and default options are warning-free.
>
>
> diff --git a/drivers/dma/amd/ae4dma/ae4dma-dev.c b/drivers/dma/amd/ae4dma/ae4dma-dev.c
> index 8de3bef41b58..6cf266280805 100644
> --- a/drivers/dma/amd/ae4dma/ae4dma-dev.c
> +++ b/drivers/dma/amd/ae4dma/ae4dma-dev.c
> @@ -106,6 +106,10 @@ int ae4_core_init(struct ae4_device *ae4)
>
>                  cmd_q->reg_control = pt->io_regs + ((i + 1) * AE4_Q_SZ);
>
> +               INIT_LIST_HEAD(&ae4cmd_q->cmd);
> +               init_waitqueue_head(&ae4cmd_q->q_w);
> +               init_completion(&ae4cmd_q->cmp);
> +
>                  ret = devm_request_irq(dev, ae4->ae4_irq[i], ae4_core_irq_handler, 0,
>                                         dev_name(pt->dev), ae4cmd_q);
>                  if (ret)
> @@ -133,9 +137,6 @@ int ae4_core_init(struct ae4_device *ae4)
>                  writel(lower_32_bits(cmd_q->qdma_tail), cmd_q->reg_control + AE4_Q_BASE_L_OFF);
>                  writel(upper_32_bits(cmd_q->qdma_tail), cmd_q->reg_control + AE4_Q_BASE_H_OFF);
>
> -               INIT_LIST_HEAD(&ae4cmd_q->cmd);
> -               init_waitqueue_head(&ae4cmd_q->q_w);
> -
>                  ae4cmd_q->pws = alloc_ordered_workqueue("ae4dma_%d", WQ_MEM_RECLAIM, ae4cmd_q->id);
>                  if (!ae4cmd_q->pws) {
>                          ae4_destroy_work(ae4);
> @@ -143,8 +144,6 @@ int ae4_core_init(struct ae4_device *ae4)
>                  }
>                  INIT_DELAYED_WORK(&ae4cmd_q->p_work, ae4_pending_work);
>                  queue_delayed_work(ae4cmd_q->pws, &ae4cmd_q->p_work,  usecs_to_jiffies(100));
> -
> -               init_completion(&ae4cmd_q->cmp);
>          }
>
>          ret = pt_dmaengine_register(pt);

Acked-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>

Thanks,
--
Basavaraj

