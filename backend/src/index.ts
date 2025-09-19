import express, { Request, Response } from 'express';

const app = express();
const port = process.env.PORT || 3001;

// Middleware to parse JSON bodies
app.use(express.json());

// A simple root endpoint
app.get('/', (req: Request, res: Response) => {
  res.send('Hello from the backend!');
});

// Mock login endpoint
app.post('/api/login', (req: Request, res: Response) => {
  const { username, pin } = req.body;

  if (username === 'owner' && pin === '1234') {
    res.json({
      success: true,
      data: {
        token: 'dummy-jwt-token-for-owner',
        user: { id: 'user-uuid-1', name: 'Shop Owner', role: 'owner' },
      },
      errors: null,
    });
  } else if (username === 'emp1' && pin === '1111') {
    res.json({
        success: true,
        data: {
          token: 'dummy-jwt-token-for-employee',
          user: { id: 'user-uuid-2', name: 'Employee One', role: 'employee' },
        },
        errors: null,
      });
  } else {
    res.status(401).json({
      success: false,
      data: null,
      errors: ['Invalid username or PIN'],
    });
  }
});

// Mock get users endpoint (owner only)
app.get('/api/users', (req: Request, res: Response) => {
    // In a real app, you'd check for an auth token here
    res.json({
        success: true,
        data: [
            { id: 'user-uuid-1', name: 'Shop Owner', role: 'owner' },
            { id: 'user-uuid-2', name: 'Employee One', role: 'employee' },
            { id: 'user-uuid-3', name: 'Employee Two', role: 'employee' },
        ],
        errors: null,
    });
});


app.listen(port, () => {
  console.log(`Backend server is running on http://localhost:${port}`);
});
