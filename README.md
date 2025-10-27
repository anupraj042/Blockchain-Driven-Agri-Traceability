Blockchain-Driven-Agri-Traceability

A blockchain-based agricultural supply chain platform that enables transparent tracking of produce from farm to consumer using QR codes and immutable blockchain records.

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                        AgriChain Platform                       │
├─────────────────────────────────────────────────────────────────┤
│  Frontend (Next.js + TypeScript + Tailwind CSS)                │
│  ┌─────────────┬─────────────┬─────────────┬─────────────┐     │
│  │   Farmer    │ Distributor │  Retailer   │  Consumer   │     │
│  │ Dashboard   │ Dashboard   │ Dashboard   │  Portal     │     │
│  └─────────────┴─────────────┴─────────────┴─────────────┘     │
├─────────────────────────────────────────────────────────────────┤
│  Data Layer                                                     │
│  ┌─────────────────────┬─────────────────────────────────────┐ │
│  │  In-Memory Storage  │        QR Code System              │ │
│  │  - Batch Data       │        - Generation                 │ │
│  │  - User Management  │        - Scanning                   │ │
│  │  - Supply Events    │        - Verification               │ │
│  └─────────────────────┴─────────────────────────────────────┘ │
├─────────────────────────────────────────────────────────────────┤
│  Blockchain Layer (Optional)                                   │
│  ┌─────────────────────┬─────────────────────────────────────┐ │
│  │   Smart Contract    │        Web3 Integration             │ │
│  │   - Batch Tracking  │        - MetaMask Support           │ │
│  │   - Ownership       │        - Ethereum Sepolia          │ │
│  │   - Quality Records │        - Transaction Logging        │ │
│  └─────────────────────┴─────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

## 🔄 Supply Chain Workflow

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│   FARMER    │───▶│ DISTRIBUTOR │───▶│  RETAILER   │───▶│  CONSUMER   │
│             │    │             │    │             │    │             │
│ • Harvest   │    │ • Quality   │    │ • Purchase  │    │ • Scan QR   │
│ • Create    │    │   Check     │    │ • Set Retail│    │ • View      │
│   Batch     │    │ • Set Price │    │   Price     │    │   History   │
│ • Mark Sold │    │ • Verify    │    │ • Inventory │    │ • Verify    │
│ • Gen QR    │    │   Batch     │    │   Mgmt      │    │   Origin    │
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘
       │                   │                   │                   │
       ▼                   ▼                   ▼                   ▼
┌─────────────┐    ┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│ Status:     │    │ Status:     │    │ Status:     │    │ Status:     │
│ HARVESTED   │    │ VERIFIED    │    │ RETAIL      │    │ CONSUMED    │
│ ↓           │    │ ↓           │    │ ↓           │    │ ↓           │
│ SOLD        │    │ Quality: A+ │    │ Price: ₹X   │    │ Complete    │
│ QR: Generated│    │ Price: ₹Y   │    │ Available   │    │ Traceability│
└─────────────┘    └─────────────┘    └─────────────┘    └─────────────┘
```

## 🚀 Getting Started

### Prerequisites

- **Node.js 18+** - [Download here](https://nodejs.org/)
- **npm** or **yarn** - Package manager
- **Git** - Version control
- **MetaMask** (Optional) - For blockchain features

### Quick Start

1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd agrichain-supply-chain
   ```

2. **Install Dependencies**
   ```bash
   npm install
   # or
   yarn install
   ```

3. **Environment Setup**
   ```bash
   cp .env.example .env.local
   ```

4. **Start Development Server**
   ```bash
   npm run dev
   # or
   yarn dev
   ```

5. **Open Application**
   - Navigate to [http://localhost:3000](http://localhost:3000)
   - The app will run in development mode with sample data

### Environment Configuration

The application supports two modes:

#### Development Mode (Default)
- Uses in-memory storage with mock data
- No blockchain connection required
- Perfect for testing and development

#### Production Mode (Blockchain Enabled)
Configure `.env.local` with:

```env
# Blockchain Configuration
NEXT_PUBLIC_BLOCKCHAIN_NETWORK=sepolia
NEXT_PUBLIC_RPC_URL=https://sepolia.infura.io/v3/YOUR_PROJECT_ID
NEXT_PUBLIC_CONTRACT_ADDRESS=your_contract_address_here
PRIVATE_KEY=your_private_key_here

# Optional: Supabase Configuration
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url_here
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key_here
```

## 📱 User Interfaces

### 🌾 Farmer Dashboard (`/farmer`)
- **Create Batches**: Add produce with type, quantity, harvest date
- **Manage Inventory**: View all created batches
- **Generate QR Codes**: Mark batches as sold to create QR codes
- **Track Status**: Monitor batch progression through supply chain

### 🚛 Distributor Dashboard (`/distributor`)
- **View Available Batches**: See all sold batches from farmers
- **Quality Verification**: Rate batches (A/B/C quality grades)
- **Price Setting**: Set wholesale prices
- **Batch Processing**: Update status to verified

### 🏪 Retailer Dashboard (`/retailer`)
- **Purchase Batches**: Buy verified batches from distributors
- **Inventory Management**: Track retail inventory
- **Retail Pricing**: Set consumer prices
- **Status Updates**: Mark batches as retail-ready

### 👥 Consumer Portal (`/consumer`)
- **QR Code Scanning**: Use camera to scan produce QR codes
- **Manual Lookup**: Enter batch IDs manually
- **Supply Chain History**: View complete farm-to-table journey
- **Origin Verification**: Verify farmer, quality, and pricing

## 🧪 Testing the Application

### Sample Data Testing
The app includes pre-loaded sample data with test QR codes:

- **QR-12345** - Organic Tomatoes (Sold)
- **QR-67890** - Fresh Lettuce (Verified)
- **QR-11111** - Organic Carrots (Retail)
- **QR-22222** - Sweet Potatoes (Harvested)

### Complete Workflow Test

1. **Farmer Flow**:
   ```
   /farmer → Create Batch → Mark as Sold → Generate QR
   ```

2. **Distributor Flow**:
   ```
   /distributor → View Sold Batches → Verify Quality → Set Price
   ```

3. **Retailer Flow**:
   ```
   /retailer → View Verified Batches → Purchase → Set Retail Price
   ```

4. **Consumer Flow**:
   ```
   /consumer → Scan QR Code → View Complete History
   ```

## 🛠️ Technology Stack

### Frontend
- **Next.js 15.5.4** - React framework with App Router
- **TypeScript** - Type-safe development
- **Tailwind CSS** - Utility-first styling
- **React 19** - UI library

### Blockchain Integration
- **Web3.js** - Ethereum interaction
- **Solidity** - Smart contract development
- **MetaMask** - Wallet integration
- **Sepolia Testnet** - Ethereum test network

### QR Code System
- **qrcode** - QR code generation
- **qr-scanner** - Camera-based scanning
- **react-qr-code** - React QR components

### Development Tools
- **ESLint** - Code linting
- **TypeScript Compiler** - Type checking

## 📁 Project Structure

```
agrichain-supply-chain/
├── src/
│   ├── app/                    # Next.js App Router pages
│   │   ├── farmer/            # Farmer dashboard
│   │   ├── distributor/       # Distributor dashboard
│   │   ├── retailer/          # Retailer dashboard
│   │   └── consumer/          # Consumer portal
│   ├── components/            # React components
│   │   ├── farmer/           # Farmer-specific components
│   │   ├── distributor/      # Distributor components
│   │   ├── retailer/         # Retailer components
│   │   └── consumer/         # Consumer components
│   ├── lib/                  # Utility libraries
│   │   ├── blockchain.ts     # Blockchain service
│   │   ├── data-store.ts     # In-memory storage
│   │   ├── data-utils.ts     # Data utilities
│   │   └── sample-data.ts    # Mock data
│   ├── types/                # TypeScript definitions
│   └── hooks/                # Custom React hooks
├── contracts/                # Smart contracts
│   └── SupplyChain.sol      # Main contract
├── .env.example             # Environment template
└── README.md               # This file
```

## 🔧 Available Scripts

```bash
# Development
npm run dev          # Start development server
npm run build        # Build for production
npm run start        # Start production server
npm run lint         # Run ESLint

# Blockchain (if configured)
npm run deploy:contract  # Deploy smart contract
```

## 🐛 Troubleshooting

### Common Issues

1. **"Batch not found" when scanning QR codes**
   - Ensure the batch was marked as "sold" by the farmer
   - Check that sample data is initialized
   - Use test buttons in consumer portal for debugging

2. **Camera not working for QR scanning**
   - Grant camera permissions in browser
   - Use HTTPS in production
   - Try manual batch ID entry as fallback

3. **Blockchain connection issues**
   - Verify MetaMask is installed and connected
   - Check network configuration (Sepolia testnet)
   - Ensure contract address is correct in `.env.local`

### Debug Mode
- Check browser console for detailed logs
- Use debug sections in farmer dashboard
- Test with sample QR codes in consumer portal

## 🚀 Deployment

### Vercel (Recommended)
1. Push code to GitHub
2. Connect repository to Vercel
3. Configure environment variables
4. Deploy automatically

### Manual Deployment
```bash
npm run build
npm run start
```

## 📚 Additional Resources

- [Blockchain Setup Guide](./BLOCKCHAIN_SETUP.md) - Detailed blockchain configuration
- [Smart Contract Documentation](./contracts/) - Contract specifications
- [Next.js Documentation](https://nextjs.org/docs) - Framework reference
- [Web3.js Guide](https://web3js.readthedocs.io/) - Blockchain integration

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.
