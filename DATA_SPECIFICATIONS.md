# Flip & Match - Data Specifications Document

## 📊 Data Architecture Overview

### Data Storage Strategy
- **Local Storage:** Puzzle definitions, user preferences, game cache
- **Firebase Firestore:** User profiles, leaderboard, game sessions
- **Assets:** Dice images, UI icons, audio files
- **Memory Cache:** Active game state, current puzzle data

## 🧩 Puzzle JSON Schema

### Complete JSON Structure
```json
{
  "meta": {
    "version": "1.0.0",
    "lastUpdated": "2024-01-01T00:00:00Z",
    "totalLevels": 10,
    "totalPuzzles": 75
  },
  "diceTypes": {
    "simple": {
      "name": "Basic Patterns",
      "description": "Simple geometric patterns for levels 1-5",
      "faces": 4,
      "rotations": [0, 90, 180, 270]
    },
    "complex": {
      "name": "Advanced Patterns", 
      "description": "Complex geometric patterns for levels 6-10",
      "faces": 4,
      "rotations": [0, 90, 180, 270]
    }
  },
  "levels": {
    "1": {
      "levelInfo": {
        "difficulty": "beginner",
        "timeLimit": 70,
        "puzzleCount": 5,
        "diceType": "simple",
        "patternVisibility": "always",
        "description": "Introduction to basic mechanics"
      },
      "puzzles": [
        {
          "id": "level_1_puzzle_1",
          "name": "First Challenge",
          "difficulty": 1,
          "estimatedTime": 45,
          "targetGrid": [
            [1, 2, 1, 2, 1],
            [2, 1, 2, 1, 2],
            [1, 2, 3, 2, 1],
            [2, 1, 2, 1, 2],
            [1, 2, 1, 2, 1]
          ],
          "targetRotations": [
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 90, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0]
          ],
          "startingGrid": [
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1]
          ],
          "startingRotations": [
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0]
          ],
          "hints": [
            "Focus on the center pattern first",
            "Use rotation to create the cross shape"
          ],
          "tags": ["beginner", "pattern", "center-focus"]
        }
      ]
    },
    "6": {
      "levelInfo": {
        "difficulty": "advanced",
        "timeLimit": 45,
        "puzzleCount": 10,
        "diceType": "complex",
        "patternVisibility": "limited",
        "patternShowTime": 10,
        "description": "Complex patterns with memory challenge"
      },
      "puzzles": [
        {
          "id": "level_6_puzzle_1",
          "name": "Memory Master",
          "difficulty": 6,
          "estimatedTime": 40,
          "targetGrid": [
            [1, 3, 2, 4, 1],
            [4, 2, 1, 3, 2],
            [2, 1, 4, 2, 3],
            [3, 4, 2, 1, 4],
            [1, 2, 3, 4, 1]
          ],
          "targetRotations": [
            [90, 0, 180, 270, 0],
            [180, 90, 0, 270, 180],
            [270, 180, 90, 0, 270],
            [0, 270, 180, 90, 0],
            [90, 0, 270, 180, 90]
          ],
          "startingGrid": [
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1],
            [1, 1, 1, 1, 1]
          ],
          "startingRotations": [
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0],
            [0, 0, 0, 0, 0]
          ],
          "memoryPattern": true,
          "bonusViewAvailable": true,
          "tags": ["advanced", "memory", "complex-rotation"]
        }
      ]
    }
  }
}
```

### JSON Schema Validation
```json
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "type": "object",
  "required": ["meta", "diceTypes", "levels"],
  "properties": {
    "meta": {
      "type": "object",
      "required": ["version", "lastUpdated", "totalLevels", "totalPuzzles"],
      "properties": {
        "version": {"type": "string", "pattern": "^\\d+\\.\\d+\\.\\d+$"},
        "lastUpdated": {"type": "string", "format": "date-time"},
        "totalLevels": {"type": "integer", "minimum": 1, "maximum": 10},
        "totalPuzzles": {"type": "integer", "minimum": 1}
      }
    },
    "levels": {
      "type": "object",
      "patternProperties": {
        "^[1-9]|10$": {
          "type": "object",
          "required": ["levelInfo", "puzzles"],
          "properties": {
            "levelInfo": {
              "type": "object",
              "required": ["difficulty", "timeLimit", "puzzleCount", "diceType"],
              "properties": {
                "timeLimit": {"type": "integer", "minimum": 25, "maximum": 70},
                "puzzleCount": {"type": "integer", "minimum": 5, "maximum": 10}
              }
            },
            "puzzles": {
              "type": "array",
              "items": {
                "type": "object",
                "required": ["id", "targetGrid", "targetRotations", "startingGrid", "startingRotations"],
                "properties": {
                  "targetGrid": {
                    "type": "array",
                    "items": {
                      "type": "array",
                      "items": {"type": "integer", "minimum": 1, "maximum": 4},
                      "minItems": 5,
                      "maxItems": 5
                    },
                    "minItems": 5,
                    "maxItems": 5
                  },
                  "targetRotations": {
                    "type": "array",
                    "items": {
                      "type": "array", 
                      "items": {"type": "integer", "enum": [0, 90, 180, 270]},
                      "minItems": 5,
                      "maxItems": 5
                    },
                    "minItems": 5,
                    "maxItems": 5
                  }
                }
              }
            }
          }
        }
      }
    }
  }
}
```

## 🎨 Dice Visual Specifications

### Simple Dice Patterns (Levels 1-5)

#### Face 1: Solid Black
```
Visual Matrix (32x32px):
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████

Asset Files:
- face_1_0.png   (0° rotation)
- face_1_90.png  (90° rotation) 
- face_1_180.png (180° rotation)
- face_1_270.png (270° rotation)
```

#### Face 2: White with Center Dot
```
Visual Matrix (32x32px):
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                ████            
                ████            
                ████            
                ████            
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                

Asset Files:
- face_2_0.png   (Center dot)
- face_2_90.png  (Same - rotationally symmetric)
- face_2_180.png (Same - rotationally symmetric)
- face_2_270.png (Same - rotationally symmetric)
```

#### Face 3: Diagonal Half Split
```
Visual Matrix (32x32px):
█                               
██                              
███                             
████                            
█████                           
██████                          
███████                         
████████                        
█████████                       
██████████                      
███████████                     
████████████                    
█████████████                   
██████████████                  
███████████████                 
████████████████                
████████████████                
███████████████                 
██████████████                  
█████████████                   
████████████                    
███████████                     
██████████                      
█████████                       
████████                        
███████                         
██████                          
█████                           
████                            
███                             
██                              
█                               

Asset Files:
- face_3_0.png   (Top-left to bottom-right)
- face_3_90.png  (Bottom-left to top-right)
- face_3_180.png (Bottom-right to top-left)  
- face_3_270.png (Top-right to bottom-left)
```

#### Face 4: Full Diagonal Split
```
Visual Matrix (32x32px):
█                               
██                              
███                             
████                            
█████                           
██████                          
███████                         
████████                        
█████████                       
██████████                      
███████████                     
████████████                    
█████████████                   
██████████████                  
███████████████                 
████████████████████████████████
████████████████████████████████
                ████████████████
                 ███████████████
                  ██████████████
                   █████████████
                    ████████████
                     ███████████
                      ██████████
                       █████████
                        ████████
                         ███████
                          ██████
                           █████
                            ████
                             ███
                              ██
                               █

Asset Files:
- face_4_0.png   (Upper-left and lower-right filled)
- face_4_90.png  (Lower-left and upper-right filled)
- face_4_180.png (Upper-right and lower-left filled)
- face_4_270.png (Lower-right and upper-left filled)
```

### Complex Dice Patterns (Levels 6-10)

#### Face 1: L-Shape Pattern
```
Visual Matrix (32x32px):
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████                        
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████

Asset Files:
- face_1_0.png   (L-shape: left vertical + bottom horizontal)
- face_1_90.png  (Rotated: top horizontal + right vertical)
- face_1_180.png (Rotated: right vertical + top horizontal)
- face_1_270.png (Rotated: bottom horizontal + left vertical)
```

#### Face 2: T-Shape Pattern
```
Visual Matrix (32x32px):
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        

Asset Files:
- face_2_0.png   (T-shape: top horizontal + center vertical down)
- face_2_90.png  (Rotated: right vertical + center horizontal left)
- face_2_180.png (Rotated: bottom horizontal + center vertical up)
- face_2_270.png (Rotated: left vertical + center horizontal right)
```

#### Face 3: Plus Pattern
```
Visual Matrix (32x32px):
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
████████████████████████████████
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        
                ████████        

Asset Files:
- face_3_0.png   (Plus: center cross pattern)
- face_3_90.png  (Same - rotationally symmetric)
- face_3_180.png (Same - rotationally symmetric)
- face_3_270.png (Same - rotationally symmetric)
```

#### Face 4: Corner Blocks
```
Visual Matrix (32x32px):
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
████████████████                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████
                ████████████████

Asset Files:
- face_4_0.png   (Top-left and bottom-right corner blocks)
- face_4_90.png  (Top-right and bottom-left corner blocks)
- face_4_180.png (Bottom-right and top-left corner blocks)
- face_4_270.png (Bottom-left and top-right corner blocks)
```

## 🗄️ Firebase Data Models

### User Collection Schema
```typescript
interface UserDocument {
  // Primary identifiers
  userId: string;           // Auto-generated Firebase UID
  username: string;         // Unique username (3-20 chars)
  email?: string;          // Optional email
  
  // Profile data
  createdAt: Timestamp;     // Account creation time
  lastLoginAt: Timestamp;   // Last login time
  profilePicture?: string;  // Optional avatar URL
  
  // Game progress
  currentLevel: number;     // 1-10, current level user is on
  totalGameTime: number;    // Total time played (milliseconds)
  gamesPlayed: number;      // Total number of games started
  gamesCompleted: number;   // Total number of games completed
  
  // Achievements
  completedLevels: number[]; // Array of completed level numbers
  bestTimes: {              // Best completion times per level
    [levelNumber: string]: number; // milliseconds
  };
  
  // Game state
  bonusViewUsed: boolean;   // Has used bonus view in current game session
  currentGameSession?: {    // Active game state (if any)
    startedAt: Timestamp;
    level: number;
    puzzleId: string;
    timeRemaining: number;
  };
  
  // Statistics
  stats: {
    averageCompletionTime: number;  // milliseconds
    fastestLevel: number;           // which level completed fastest
    slowestLevel: number;           // which level took longest
    totalDiceFlips: number;         // lifetime dice face changes
    totalDiceRotations: number;     // lifetime dice rotations
    bonusViewUsageCount: number;    // how many times used bonus view
    pauseCount: number;             // how many times paused games
  };
  
  // Preferences
  settings: {
    musicEnabled: boolean;
    vibrationEnabled: boolean;
    analyticsEnabled: boolean;
  };
}
```

### Leaderboard Collection Schema
```typescript
interface LeaderboardEntry {
  // Primary data
  entryId: string;          // Auto-generated document ID
  userId: string;           // Reference to user document
  username: string;         // Cached username for display
  
  // Score data
  totalTime: number;        // Total completion time (milliseconds)
  completedAt: Timestamp;   // When this score was achieved
  levelsCompleted: number;  // Number of levels completed (1-10)
  
  // Ranking data
  globalRank?: number;      // Current global ranking
  weeklyRank?: number;      // Current weekly ranking
  monthlyRank?: number;     // Current monthly ranking
  
  // Game session details
  gameDetails: {
    levelTimes: number[];   // Time taken for each level
    bonusViewUsed: boolean; // Whether bonus view was used
    totalPauses: number;    // Number of times game was paused
    deviceType: string;     // "ios" | "android"
    gameVersion: string;    // App version when score achieved
  };
  
  // Verification
  verified: boolean;        // Score verification status
  submittedAt: Timestamp;   // When score was submitted
}
```

### Game Session Collection Schema
```typescript
interface GameSession {
  // Session identification
  sessionId: string;        // Auto-generated session ID
  userId: string;           // Reference to user
  
  // Session timing
  startedAt: Timestamp;     // Session start time
  endedAt?: Timestamp;      // Session end time (if completed)
  duration?: number;        // Total session time (milliseconds)
  
  // Game progress
  currentLevel: number;     // Current level being played
  currentPuzzleId: string;  // Current puzzle being attempted
  isCompleted: boolean;     // Whether session was completed
  isAbandoned: boolean;     // Whether session was abandoned
  
  // Game actions
  actions: GameAction[];    // Array of all game actions
  
  // Performance data
  performance: {
    diceFlipCount: number;     // Total dice flips this session
    diceRotationCount: number; // Total dice rotations this session
    pauseCount: number;        // Number of pauses
    bonusViewUsed: boolean;    // Whether bonus view was used
    averageActionTime: number; // Average time between actions
  };
  
  // Device and context
  deviceInfo: {
    platform: string;         // "ios" | "android"
    deviceModel: string;       // Device model
    appVersion: string;        // App version
    orientation: string;       // "portrait" | "landscape"
  };
}

interface GameAction {
  timestamp: Timestamp;      // When action occurred
  type: ActionType;          // Type of action
  data: any;                 // Action-specific data
  duration?: number;         // How long action took (if applicable)
}

enum ActionType {
  GAME_STARTED = "game_started",
  LEVEL_STARTED = "level_started", 
  PUZZLE_STARTED = "puzzle_started",
  DICE_FLIPPED = "dice_flipped",
  DICE_ROTATED = "dice_rotated",
  BONUS_VIEW_USED = "bonus_view_used",
  GAME_PAUSED = "game_paused",
  GAME_RESUMED = "game_resumed",
  PUZZLE_COMPLETED = "puzzle_completed",
  LEVEL_COMPLETED = "level_completed",
  GAME_COMPLETED = "game_completed",
  GAME_ABANDONED = "game_abandoned"
}
```

## 📁 Asset Organization

### Directory Structure
```
assets/
├── images/
│   ├── dice/
│   │   ├── simple/
│   │   │   ├── face_1_0.png     (32x32, PNG24)
│   │   │   ├── face_1_90.png
│   │   │   ├── face_1_180.png
│   │   │   ├── face_1_270.png
│   │   │   ├── face_2_0.png
│   │   │   ├── face_2_90.png
│   │   │   ├── face_2_180.png
│   │   │   ├── face_2_270.png
│   │   │   ├── face_3_0.png
│   │   │   ├── face_3_90.png
│   │   │   ├── face_3_180.png
│   │   │   ├── face_3_270.png
│   │   │   ├── face_4_0.png
│   │   │   ├── face_4_90.png
│   │   │   ├── face_4_180.png
│   │   │   └── face_4_270.png
│   │   └── complex/
│   │       ├── face_1_0.png     (32x32, PNG24)
│   │       ├── face_1_90.png
│   │       ├── [... same pattern as simple]
│   │       └── face_4_270.png
│   ├── ui/
│   │   ├── icons/
│   │   │   ├── play_icon.png      (24x24, PNG24, transparent)
│   │   │   ├── settings_icon.png  (24x24, PNG24, transparent)
│   │   │   ├── leaderboard_icon.png (24x24, PNG24, transparent)
│   │   │   ├── music_icon.png     (24x24, PNG24, transparent)
│   │   │   ├── pause_icon.png     (24x24, PNG24, transparent)
│   │   │   ├── flip_icon.png      (32x32, PNG24, transparent)
│   │   │   ├── bonus_view_icon.png (24x24, PNG24, transparent)
│   │   │   ├── timer_icon.png     (20x20, PNG24, transparent)
│   │   │   ├── resume_icon.png    (24x24, PNG24, transparent)
│   │   │   ├── home_icon.png      (24x24, PNG24, transparent)
│   │   │   └── retry_icon.png     (24x24, PNG24, transparent)
│   │   └── backgrounds/
│   │       └── bg_splash.png      (1080x1920, PNG24)
│   └── animations/
│       ├── loading_spinner.gif    (48x48, GIF, optimized)
│       └── success_animation.gif  (64x64, GIF, optimized)
├── audio/
│   ├── lofi.mp3          (128kbps, stereo, 3-5 min loop)
│   ├── techno.mp3        (128kbps, stereo, 3-5 min loop)  
│   └── synthwave.mp3     (128kbps, stereo, 3-5 min loop)
└── data/
    └── puzzles.json      (Complete puzzle definitions)
```

### Asset Optimization Guidelines
- **Images:** PNG24 with transparency, optimized for mobile
- **Icons:** 24x24px base size, scalable for different densities
- **Dice:** 32x32px base size, clean geometric patterns
- **Audio:** 128kbps MP3, loopable tracks 3-5 minutes
- **Total Bundle Size:** <50MB for initial download

---

**Data Review:** Quarterly  
**Asset Optimization:** Monthly  
**Schema Migration:** As needed  
**Performance Monitoring:** Continuous 